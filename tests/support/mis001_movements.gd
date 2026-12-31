extends RefCounted
## Traduce las notas de movimiento accesibles a pares de posiciones comprobables.

const Graph = preload("res://src/domain/spatial/spatial_graph.gd")


static func compile(states: Array, movements: Array, fixture: RefCounted,
		omitted: String = "", excluded: String = "") -> Array[Dictionary]:
	var graph: Graph = Graph.new(fixture)
	var scenario: Dictionary = fixture.scenario()
	var by_id: Dictionary = {}
	var by_state: Dictionary = {}
	var available: Array[String] = []
	var internal: Dictionary = {}
	for cell: Dictionary in scenario.cells:
		by_id[cell.id] = cell
		if cell.occupiable:
			available.append(cell.id)
		internal[cell.id] = []
	for edge: Dictionary in scenario.edges:
		if edge.traversal_allowed and by_id[edge.from_cell].room_id == by_id[edge.to_cell].room_id:
			internal[edge.from_cell].append(edge.to_cell)
	for state: Dictionary in states:
		by_state[state.id] = state
	var compiled: Array[Dictionary] = []
	for movement: Dictionary in movements:
		if movement.id == excluded:
			continue
		var starts: Array = _domain(by_state[movement.from], movement.suspect, omitted, available)
		var ends: Array = _domain(by_state[movement.to], movement.suspect, omitted, available)
		var pairs: Array[Array] = []
		for origin: String in starts:
			var allowed_in_room: Dictionary = _inside(origin, internal) if movement.rule == "same_room" else {}
			if movement.rule == "last_door":
				var from_door: String = movement.door[0]
				var to_door: String = movement.door[1]
				if graph.shortest_distance(origin, from_door) >= 0 and graph.shortest_distance(from_door, to_door) == 1:
					allowed_in_room = _inside(to_door, internal)
			for destination: String in ends:
				if _matches(movement, by_id[origin], by_id[destination], allowed_in_room, graph):
					pairs.append([origin, destination])
		compiled.append({"kind": "pairs", "from": [movement.from, movement.suspect],
			"to": [movement.to, movement.suspect], "pairs": pairs})
	return compiled


static func _domain(state: Dictionary, suspect: String, omitted: String, open_cells: Array) -> Array:
	if state.id == omitted:
		return open_cells
	for clue: Dictionary in state.clues:
		if clue.suspect == suspect:
			return clue.cells
	return []


static func _inside(first: String, internal: Dictionary) -> Dictionary:
	var reachable: Dictionary = {first: true}
	var queue: Array[String] = [first]
	var head: int = 0
	while head < queue.size():
		var current: String = queue[head]
		head += 1
		for next: String in internal[current]:
			if not reachable.has(next):
				reachable[next] = true
				queue.append(next)
	return reachable


static func _matches(rule: Dictionary, a: Dictionary, b: Dictionary,
		allowed: Dictionary, graph: Graph) -> bool:
	match rule.rule:
		"same_room", "last_door":
			return allowed.has(b.id)
		"north_column", "north_distance":
			var north: int = a.row - b.row
			if north <= 0 or a.column != b.column or a.room_id != b.room_id:
				return false
			if rule.rule == "north_distance" and north != int(rule.steps):
				return false
			return graph.shortest_distance(a.id, b.id) == north
	return false
