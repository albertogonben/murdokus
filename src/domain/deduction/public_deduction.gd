extends RefCounted
## Unicidad espacial de los tableros incluidos a partir de premisas públicas justificadas.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const Graph = preload("res://src/domain/spatial/spatial_graph.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")

enum Outcome { ZERO, ONE, MULTIPLE, INDETERMINATE }


class State:
	extends RefCounted

	var fixture: Fixture
	var included_board: bool

	func _init(public_fixture: Fixture, has_board: bool = true) -> void:
		fixture = public_fixture
		included_board = has_board


class Result:
	extends RefCounted

	var outcome: Outcome = Outcome.INDETERMINATE
	var diagnostic: String = ""
	var visited_nodes: int = 0
	var witnesses: Array[Dictionary] = []


class Snapshot:
	extends RefCounted

	var state_id: String
	var ordinal: int
	var graph: Graph
	var rules: Rules
	var variables: Dictionary[String, int] = {}
	var distance_cache: Dictionary[String, Dictionary] = {}

	func distances_from(cell: String) -> Dictionary:
		if not distance_cache.has(cell):
			distance_cache[cell] = graph.distances_from(cell)
		return distance_cache[cell]


class Relation:
	extends RefCounted

	var from_index: int
	var to_index: int
	var allowed: Dictionary[String, Dictionary] = {}

	func _init(origin: int, destination: int) -> void:
		from_index = origin
		to_index = destination

	func add(origin: String, destination: String) -> void:
		if not allowed.has(origin):
			allowed[origin] = {}
		allowed[origin][destination] = true


class Problem:
	extends RefCounted

	var cells: Dictionary[String, Vector2i] = {}
	var states: Dictionary[String, Snapshot] = {}
	var boards: Array[Snapshot] = []
	var domains: Array[Array] = []
	var relations: Array[Relation] = []


class Branch:
	extends RefCounted

	var domains: Array[Array]
	var index: int
	var next_value: int = 0

	func _init(candidates: Array[Array], variable: int) -> void:
		domains = candidates
		index = variable


func solve(states: Array[State], premises: Array[Dictionary], max_nodes: int) -> Result:
	var result: Result = Result.new()
	if max_nodes < 0:
		result.diagnostic = "invalid_budget"
		return result
	var problem: Problem = Problem.new()
	result.diagnostic = _load_states(problem, states)
	if not result.diagnostic.is_empty():
		return result
	for index: int in range(premises.size()):
		if not _add_premise(problem, premises[index]):
			result.diagnostic = "invalid_premise[%d]" % index
			return result
	_search(problem, max_nodes, result)
	return result


func _load_states(problem: Problem, states: Array[State]) -> String:
	var by_id: Dictionary[String, State] = {}
	var ordinals: Dictionary[int, int] = {}
	for state: State in states:
		if state == null or state.fixture == null:
			return "missing_fixture"
		var metadata: Dictionary = state.fixture.state()
		if by_id.has(metadata.id) or ordinals.has(metadata.ordinal):
			return "duplicate_state"
		by_id[metadata.id] = state
		ordinals[metadata.ordinal] = metadata.minute
	var timeline: Array[int] = ordinals.keys()
	timeline.sort()
	for index: int in range(1, timeline.size()):
		if ordinals[timeline[index]] < ordinals[timeline[index - 1]]:
			return "invalid_timeline"
	var ids: Array[String] = by_id.keys()
	ids.sort()
	var baseline: Array = []
	for state_id: String in ids:
		var state: State = by_id[state_id]
		var fixture: Fixture = state.fixture
		var scenario: Dictionary = fixture.scenario()
		var mission: Dictionary = fixture.mission()
		var suspects: Array[String] = []
		suspects.assign(fixture.board().suspect_ids)
		suspects.sort()
		var geometry: Dictionary[String, Vector2i] = {}
		var occupiable: Array[String] = []
		for cell: Dictionary in scenario.cells:
			geometry[cell.id] = Vector2i(cell.column, cell.row)
			if cell.occupiable:
				occupiable.append(cell.id)
		var identity: Array = [mission.id, mission.version, scenario.id, scenario.version,
			scenario.width, scenario.height, suspects, geometry]
		if baseline.is_empty():
			baseline = identity
			problem.cells = geometry
		elif identity != baseline:
			return "incompatible_states"
		var snapshot: Snapshot = Snapshot.new()
		snapshot.state_id = state_id
		snapshot.ordinal = fixture.state().ordinal
		snapshot.graph = Graph.new(fixture)
		occupiable.sort()
		for suspect: String in suspects:
			snapshot.variables[suspect] = problem.domains.size()
			problem.domains.append(occupiable)
		problem.states[state_id] = snapshot
		if state.included_board:
			snapshot.rules = Rules.new(fixture)
			problem.boards.append(snapshot)
	return "" if not problem.boards.is_empty() else "missing_board"


func _add_premise(problem: Problem, premise: Dictionary) -> bool:
	var kind: Variant = premise.get("kind")
	if not kind is String:
		return false
	if kind == "cells":
		var index: int = _position_index(problem, premise.get("position"))
		if premise.size() != 3 or index < 0 or not _known_cells(problem, premise.get("cells")):
			return false
		_restrict(problem, index, premise.cells)
		return true
	var origin: int = _position_index(problem, premise.get("from"))
	var destination: int = _position_index(problem, premise.get("to"))
	if origin < 0 or destination < 0:
		return false
	var relation: Relation = Relation.new(origin, destination)
	match kind:
		"pairs":
			if premise.size() != 4 or not premise.get("pairs") is Array:
				return false
			for pair: Variant in premise.pairs:
				if not _known_cells(problem, pair) or pair.size() != 2:
					return false
				relation.add(pair[0], pair[1])
		"distance", "route":
			var graph_state: Variant = premise.get("graph_state")
			if not graph_state is String or not problem.states.has(graph_state):
				return false
			var snapshot: Snapshot = problem.states[graph_state]
			if kind == "distance":
				if not _add_distances(problem, premise, snapshot, relation):
					return false
			else:
				return _add_route(problem, premise, snapshot.graph, relation)
		_:
			return false
	problem.relations.append(relation)
	return true


func _position_index(problem: Problem, position: Variant) -> int:
	if not position is Array or position.size() != 2:
		return -1
	if not position[0] is String or not position[1] is String or not problem.states.has(position[0]):
		return -1
	return problem.states[position[0]].variables.get(position[1], -1)


func _known_cells(problem: Problem, cells: Variant) -> bool:
	if not cells is Array:
		return false
	for cell: Variant in cells:
		if not cell is String or not problem.cells.has(cell):
			return false
	return true


func _restrict(problem: Problem, index: int, allowed: Array) -> void:
	var domain: Array[String] = []
	for cell: String in problem.domains[index]:
		if allowed.has(cell):
			domain.append(cell)
	problem.domains[index] = domain


func _add_distances(problem: Problem, premise: Dictionary, snapshot: Snapshot, relation: Relation) -> bool:
	var minimum: Variant = premise.get("minimum")
	var maximum: Variant = premise.get("maximum")
	if premise.size() != 6 or not minimum is int or not maximum is int:
		return false
	if minimum < 0 or (maximum != -1 and maximum < minimum):
		return false
	for origin: String in problem.domains[relation.from_index]:
		var distances: Dictionary = snapshot.distances_from(origin)
		for destination: String in problem.domains[relation.to_index]:
			var distance: int = distances.get(destination, Graph.UNREACHABLE)
			if distance >= minimum and (maximum == -1 or distance <= maximum):
				relation.add(origin, destination)
	return true


func _add_route(problem: Problem, premise: Dictionary, graph: Graph, relation: Relation) -> bool:
	if premise.size() != 5 or not _known_cells(problem, premise.get("cells")) or premise.cells.is_empty():
		return false
	var origin: Snapshot = problem.states[premise.from[0]]
	var destination: Snapshot = problem.states[premise.to[0]]
	if premise.from[1] != premise.to[1] or origin.ordinal >= destination.ordinal:
		return false
	var route: Array[String] = []
	route.assign(premise.cells)
	if graph.route_length(route) == Graph.UNREACHABLE:
		_restrict(problem, relation.from_index, [])
	else:
		_restrict(problem, relation.from_index, [route.front()])
		_restrict(problem, relation.to_index, [route.back()])
	return true


func _search(problem: Problem, max_nodes: int, result: Result) -> void:
	var domains: Array[Array] = problem.domains.duplicate()
	var branches: Array[Branch] = []
	var first_projection: Dictionary = {}
	while result.visited_nodes < max_nodes:
		result.visited_nodes += 1
		if _propagate(problem, domains) and not _forced_projection(problem, domains, first_projection):
			var index: int = _choose_variable(domains)
			if index >= 0:
				branches.append(Branch.new(domains, index))
			else:
				var witness: Dictionary = _project(problem, domains)
				result.witnesses.append(witness)
				if result.witnesses.size() == 2:
					result.outcome = Outcome.MULTIPLE
					return
				first_projection = witness
		while not branches.is_empty():
			var branch: Branch = branches.back()
			var candidates: Array = branch.domains[branch.index]
			if branch.next_value < candidates.size():
				domains = branch.domains.duplicate()
				domains[branch.index] = [candidates[branch.next_value]]
				branch.next_value += 1
				break
			branches.pop_back()
		if branches.is_empty():
			result.outcome = Outcome.ZERO if result.witnesses.is_empty() else Outcome.ONE
			return
	result.diagnostic = "node_limit"


func _propagate(problem: Problem, domains: Array[Array]) -> bool:
	for domain: Array in domains:
		if domain.is_empty():
			return false
	var changed: bool = true
	while changed:
		changed = false
		for board: Snapshot in problem.boards:
			var removed: int = _prune_board(board, problem.cells, domains)
			if removed < 0:
				return false
			changed = changed or removed > 0
		for relation: Relation in problem.relations:
			var removed: int = _prune_relation(relation, domains)
			if removed < 0:
				return false
			changed = changed or removed > 0
	return true


func _prune_board(board: Snapshot, geometry: Dictionary[String, Vector2i], domains: Array[Array]) -> int:
	var singletons: Dictionary[String, String] = {}
	for suspect: String in board.variables:
		var domain: Array = domains[board.variables[suspect]]
		if domain.size() == 1:
			singletons[suspect] = domain[0]
	if singletons.is_empty():
		return 0
	if not board.rules.assess(singletons).is_valid():
		return -1
	# Los dominios ya contienen solo casillas ocupables de su estado.
	var occupied_rows: Dictionary[int, bool] = {}
	var occupied_columns: Dictionary[int, bool] = {}
	for cell: String in singletons.values():
		var point: Vector2i = geometry[cell]
		occupied_rows[point.y] = true
		occupied_columns[point.x] = true
	var removed: int = 0
	for suspect: String in board.variables:
		if singletons.has(suspect):
			continue
		var index: int = board.variables[suspect]
		var kept: Array[String] = []
		for cell: String in domains[index]:
			var point: Vector2i = geometry[cell]
			if not occupied_rows.has(point.y) and not occupied_columns.has(point.x):
				kept.append(cell)
		if kept.is_empty():
			return -1
		removed += domains[index].size() - kept.size()
		domains[index] = kept
	return removed


func _prune_relation(relation: Relation, domains: Array[Array]) -> int:
	var origins: Array = domains[relation.from_index]
	var destinations: Array = domains[relation.to_index]
	var kept_origins: Array[String] = []
	var supported_destinations: Dictionary[String, bool] = {}
	for origin: String in origins:
		var allowed: Dictionary = relation.allowed.get(origin, {})
		var supported: bool = false
		for destination: String in destinations:
			if allowed.has(destination) and (relation.from_index != relation.to_index or origin == destination):
				supported = true
				supported_destinations[destination] = true
		if supported:
			kept_origins.append(origin)
	if kept_origins.is_empty():
		return -1
	var kept_destinations: Array[String] = []
	for destination: String in destinations:
		if supported_destinations.has(destination):
			kept_destinations.append(destination)
	domains[relation.from_index] = kept_origins
	domains[relation.to_index] = kept_destinations
	return origins.size() - kept_origins.size() + destinations.size() - kept_destinations.size()


func _choose_variable(domains: Array[Array]) -> int:
	var selected: int = -1
	for index: int in range(domains.size()):
		if domains[index].size() > 1 and (selected < 0 or domains[index].size() < domains[selected].size()):
			selected = index
	return selected


func _forced_projection(problem: Problem, domains: Array[Array], witness: Dictionary) -> bool:
	if witness.is_empty():
		return false
	for board: Snapshot in problem.boards:
		for suspect: String in board.variables:
			var domain: Array = domains[board.variables[suspect]]
			if domain.size() != 1 or domain[0] != witness[board.state_id][suspect]:
				return false
	return true


func _project(problem: Problem, domains: Array[Array]) -> Dictionary:
	var witness: Dictionary = {}
	for board: Snapshot in problem.boards:
		var positions: Dictionary[String, String] = {}
		for suspect: String in board.variables:
			positions[suspect] = domains[board.variables[suspect]][0]
		witness[board.state_id] = positions
	return witness
