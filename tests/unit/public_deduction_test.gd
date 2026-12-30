extends SceneTree

const Deduction = preload("res://src/domain/deduction/public_deduction.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const FIXTURE: String = "res://tests/fixtures/public_spatial_board.json"
const SUSPECTS: Array[String] = ["FIX-A", "FIX-B"]

# Referencia manual del fixture FIX-003. Sin importar BFS ni reglas de producción.
const SHORTEST: Dictionary = {
	"A1": {"A1": 0, "A2": 3, "B1": 1, "B3": 3},
	"A2": {"A1": 3, "A2": 0, "B1": 2, "B3": 2},
	"B1": {"A1": 1, "A2": 2, "B1": 0, "B3": 2},
	"B3": {"B3": 0},
	"C3": {"C3": 0},
}
const STEPS: Array = [
	["A1", "B1"], ["B1", "A1"], ["B1", "B2"], ["B2", "B1"],
	["B2", "A2"], ["A2", "B2"], ["B2", "B3"],
]

var _solver: Deduction = Deduction.new()
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(FIXTURE))
	var first: Deduction.State = _state(data, "S0", 0)
	var second: Deduction.State = _state(data, "S1", 1)
	var context: Deduction.State = _state(data, "C", 2, false)
	if first == null or second == null or context == null:
		quit(1)
		return
	var states: Array[Deduction.State] = [first, second]
	var local: Array[Dictionary] = [_cells("S0", "FIX-A", ["A1"]), _cells("S1", "FIX-A", ["B1"])]
	var same_cell: Dictionary = _distance(["S0", "FIX-B"], ["S1", "FIX-B"], 0, 0)
	var joint: Array[Dictionary] = local.duplicate()
	joint.append(same_cell)
	_compare([first], [local[0]], 2, "dos alternativas locales en S0")
	_compare([second], [local[1]], 2, "dos alternativas locales en S1")
	var ambiguous: Deduction.Result = _compare(states, local, 4, "ambigüedad conjunta")
	var unique: Deduction.Result = _compare(states, joint, 1, "cruce que fija ambas posiciones de B")
	_expect(unique.witnesses == [{"S0": {"FIX-A": "A1", "FIX-B": "C3"},
		"S1": {"FIX-A": "B1", "FIX-B": "C3"}}], "testigo conjunto esperado")
	_compare(states, joint + [_cells("S1", "FIX-B", ["A2"])], 0, "contradicción entre estados")
	_compare(states, [local[0], _cells("S0", "FIX-A", ["A2"])], 0, "dos premisas unarias incompatibles")
	_compare(states, [_cells("S0", "FIX-A", ["A3", "B2"])], 0, "obstáculo y casilla de paso")
	_compare(states, [_cells("S0", "FIX-A", [])], 0, "dominio vacío")

	var reversed: Deduction.Result = _solver.solve([second, first], [same_cell, local[1], local[0]], 1000)
	_expect(reversed.outcome == unique.outcome and reversed.witnesses == unique.witnesses,
		"misma proyección al invertir entradas")
	var permuted: Dictionary = data.duplicate(true)
	permuted.scenario.cells.reverse()
	permuted.scenario.edges.reverse()
	permuted.board.suspect_ids.reverse()
	var reordered: Deduction.State = _state(permuted, "S1", 1)
	if reordered != null:
		var repeated: Deduction.Result = _solver.solve([first, reordered], local, 1000)
		_expect(repeated.witnesses == ambiguous.witnesses and repeated.visited_nodes == ambiguous.visited_nodes,
			"desempate estable ante cambios de orden en el fixture")
	_budget(states, local, ambiguous)
	_movement(states)
	_relations(states, local)
	_graph_snapshots(first, data)
	var context_states: Array[Deduction.State] = [first, context, second]
	_compare(context_states, joint, 1, "varios modelos completos con la misma proyección")
	_compare(context_states, joint + [_cells("C", "FIX-A", ["A1"]), _cells("C", "FIX-B", ["A1"])],
		1, "dos sospechosos pueden coincidir en un estado sin tablero")
	_compare(context_states, local, 4, "dos proyecciones aunque se ramifique antes en contexto")
	_invalid(states, data, context)

	if _failures == 0:
		print("PASS F3-T04 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _state(source: Dictionary, id: String, ordinal: int, included: bool = true) -> Deduction.State:
	var data: Dictionary = source.duplicate(true)
	data.state = {"id": id, "ordinal": ordinal, "minute": ordinal * 10}
	data.board.id = "BOARD-" + id
	data.board.state_id = id
	var parsed: Schema.Result = Schema.new().fixture(data)
	_expect(parsed.ok(), "fixture público %s (%s %s)" % [id, parsed.code, parsed.path])
	return Deduction.State.new(parsed.fixture, included) if parsed.ok() else null


func _cells(state: String, suspect: String, allowed: Array) -> Dictionary:
	return {"kind": "cells", "position": [state, suspect], "cells": allowed}


func _distance(from: Array, to: Array, minimum: int, maximum: int, graph_state: String = "S0") -> Dictionary:
	return {"kind": "distance", "from": from, "to": to, "graph_state": graph_state,
		"minimum": minimum, "maximum": maximum}


func _movement(states: Array[Deduction.State]) -> void:
	var fixed: Array[Dictionary] = [
		_cells("S0", "FIX-A", ["A1"]), _cells("S1", "FIX-A", ["A2"]),
		_cells("S0", "FIX-B", ["C3"]), _cells("S1", "FIX-B", ["C3"]),
	]
	var start: Array = ["S0", "FIX-A"]
	var end: Array = ["S1", "FIX-A"]
	for bounds: Array in [[3, 3], [3, -1], [0, 3], [2, 4]]:
		_compare(states, fixed + [_distance(start, end, bounds[0], bounds[1])], 1, "BFS %s" % [bounds])
	_compare(states, fixed + [_distance(start, end, 0, 2)], 0, "el paso directo está cerrado")
	_compare(states, fixed + [_distance(start, end, 5, 5)], 0, "BFS y recorrido miden magnitudes distintas")
	var route: Dictionary = {"kind": "route", "from": start, "to": end, "graph_state": "S0",
		"cells": ["A1", "B1", "A1", "B1", "B2", "A2"]}
	_compare(states, fixed + [route], 1, "recorrido documentado de cinco pasos con vuelta")
	_compare(states, [fixed[2], fixed[3], route], 1, "el recorrido restringe los dos extremos")
	var closed: Dictionary = route.duplicate()
	closed.cells = ["A1", "A2"]
	_compare(states, fixed + [closed], 0, "ruta documentada incompatible con puerta cerrada")
	var endpoints: Array[Dictionary] = [_cells("S0", "FIX-A", ["A1"]), _cells("S1", "FIX-A", ["B3"])]
	_compare(states, endpoints + [_distance(start, end, 0, -1)], 4, "alcanzabilidad dirigida")
	_compare(states, endpoints + [_distance(end, start, 0, -1)], 0, "inalcanzable con mínimo cero")
	endpoints[1] = _cells("S1", "FIX-A", ["C3"])
	_compare(states, endpoints, 6, "sin límite de movimiento implícito entre estados")
	_compare(states, endpoints + [_distance(start, end, 0, -1)], 0, "acceso explícito a casilla aislada")


func _graph_snapshots(first: Deduction.State, data: Dictionary) -> void:
	var modified: Dictionary = data.duplicate(true)
	for edge: Dictionary in modified.scenario.edges:
		if edge.from_cell == "B2" and edge.to_cell == "B3":
			edge.traversal_allowed = false
	var closed: Deduction.State = _state(modified, "CLOSED", 3)
	if closed == null:
		return
	var states: Array[Deduction.State] = [first, closed]
	var fixed: Array[Dictionary] = [
		_cells("S0", "FIX-A", ["A1"]), _cells("CLOSED", "FIX-A", ["B3"]),
	]
	var origin: Array = ["S0", "FIX-A"]
	var destination: Array = ["CLOSED", "FIX-A"]
	_compare(states, fixed + [_distance(origin, destination, 3, 3)], 4, "acceso abierto en el grafo citado")
	_compare(states, fixed + [_distance(origin, destination, 3, 3, "CLOSED")], 0,
		"misma geometría con acceso cerrado en el grafo citado")


func _relations(states: Array[Deduction.State], local: Array[Dictionary]) -> void:
	# Subconjuntos exhaustivos de los cuatro pares entre las alternativas locales.
	var choices: Array = [["B3", "A2"], ["B3", "C3"], ["C3", "A2"], ["C3", "C3"]]
	for mask: int in range(16):
		var allowed: Array = []
		for index: int in range(choices.size()):
			if (mask & (1 << index)) != 0:
				allowed.append(choices[index])
		var pairs: Dictionary = {"kind": "pairs", "from": ["S0", "FIX-B"], "to": ["S1", "FIX-B"],
			"pairs": allowed}
		_compare(states, local + [pairs], allowed.size(), "transición explícita con máscara %d" % mask)
	var self_relation: Dictionary = {"kind": "pairs", "from": ["S0", "FIX-B"], "to": ["S0", "FIX-B"],
		"pairs": [["C3", "C3"], ["B3", "A2"]]}
	_compare(states, local + [self_relation], 2, "una variable recibe un solo valor aunque intervenga dos veces")


func _budget(states: Array[Deduction.State], premises: Array[Dictionary], full: Deduction.Result) -> void:
	_expect(full.outcome == Deduction.Outcome.MULTIPLE, "búsqueda de referencia alcanza dos testigos")
	var after_first: bool = false
	for budget: int in range(full.visited_nodes):
		var limited: Deduction.Result = _solver.solve(states, premises, budget)
		_expect(limited.outcome == Deduction.Outcome.INDETERMINATE and limited.diagnostic == "node_limit"
			and limited.visited_nodes == budget, "presupuesto agotado tras %d nodos" % budget)
		if limited.witnesses.size() == 1:
			after_first = true
			_expect(limited.witnesses[0] == full.witnesses[0], "un testigo con búsqueda incompleta")
	_expect(after_first, "se agotó el presupuesto después del primer testigo")
	var exact: Deduction.Result = _solver.solve(states, premises, full.visited_nodes)
	_expect(exact.outcome == full.outcome and exact.witnesses == full.witnesses, "presupuesto exacto")
	var one_board: Array[Deduction.State] = [states[0]]
	var unique_premises: Array[Dictionary] = [
		_cells("S0", "FIX-A", ["A1", "B1"]), _cells("S0", "FIX-B", ["B3", "B1"]),
	]
	var unique: Deduction.Result = _compare(one_board, unique_premises, 1, "unicidad tras agotar otra rama")
	var provisional: Deduction.Result = _solver.solve(one_board, unique_premises, unique.visited_nodes - 1)
	_expect(provisional.outcome == Deduction.Outcome.INDETERMINATE and provisional.diagnostic == "node_limit"
		and provisional.witnesses == unique.witnesses, "el primer testigo no certifica unicidad")
	var impossible: Array[Dictionary] = [
		_cells("S0", "FIX-A", ["A1", "A2"]), _cells("S0", "FIX-B", ["A1", "A2"]),
	]
	var zero: Deduction.Result = _compare(one_board, impossible, 0, "conflicto de fila descubierto en búsqueda")
	var incomplete: Deduction.Result = _solver.solve(one_board, impossible, zero.visited_nodes - 1)
	_expect(incomplete.outcome == Deduction.Outcome.INDETERMINATE and incomplete.witnesses.is_empty(),
		"presupuesto agotado sin testigo tampoco certifica ausencia")


func _invalid(states: Array[Deduction.State], data: Dictionary, context: Deduction.State) -> void:
	var invalid: Array[Dictionary] = [
		_cells("S0", "FIX-V", ["A1"]), _cells("unknown", "FIX-A", ["A1"]),
		_cells("S0", "FIX-A", ["unknown"]), _cells("S0", "FIX-A", [null]),
		{"kind": "cells", "position": ["S0", "FIX-A"], "cells": ["A1"], "hidden_truth": "A1"},
		{"kind": "testimony", "position": ["S0", "FIX-A"], "cells": ["A1"]},
		_distance(["S0", "FIX-A"], ["S1", "FIX-A"], 4, 3),
		_distance(["S0", "FIX-A"], ["S1", "FIX-A"], 0, 3, "unknown"),
		{"kind": "route", "from": ["S1", "FIX-A"], "to": ["S0", "FIX-A"], "graph_state": "S0", "cells": ["A1"]},
	]
	for index: int in range(invalid.size()):
		var result: Deduction.Result = _solver.solve(states, [invalid[index]], 1000)
		_expect(result.outcome == Deduction.Outcome.INDETERMINATE and result.diagnostic == "invalid_premise[0]"
			and result.visited_nodes == 0 and result.witnesses.is_empty(), "premisa inválida %d" % index)
	_expect(_solver.solve([context], [], 1000).diagnostic == "missing_board", "conjunto sin tablero")
	_expect(_solver.solve([states[0], states[0]], [], 1000).diagnostic == "duplicate_state", "ID repetido")
	_expect(_solver.solve(states, [], -1).diagnostic == "invalid_budget", "presupuesto negativo")
	var modified: Dictionary = data.duplicate(true)
	modified.scenario.width = 4
	var other: Deduction.State = _state(modified, "OTHER", 3)
	if other != null:
		_expect(_solver.solve([states[0], other], [], 1000).diagnostic == "incompatible_states", "geometría distinta")


func _compare(states: Array[Deduction.State], premises: Array, expected: int,
		label: String) -> Deduction.Result:
	var projections: Array[Dictionary] = []
	var typed_premises: Array[Dictionary] = []
	typed_premises.assign(premises)
	_enumerate(states, typed_premises, 0, {}, projections)
	_expect(projections.size() == expected, "%s · enumerador devuelve %d, esperadas %d" % [
		label, projections.size(), expected])
	var result: Deduction.Result = _solver.solve(states, typed_premises, 1000)
	var outcome: Deduction.Outcome = Deduction.Outcome.MULTIPLE
	if expected == 0:
		outcome = Deduction.Outcome.ZERO
	elif expected == 1:
		outcome = Deduction.Outcome.ONE
	_expect(result.outcome == outcome and result.diagnostic.is_empty(), "%s · CSP devuelve %s (%s)" % [
		label, Deduction.Outcome.keys()[result.outcome], result.diagnostic])
	_expect(result.witnesses.size() == mini(2, expected), "%s · número de testigos" % label)
	for witness: Dictionary in result.witnesses:
		_expect(projections.has(witness), "%s · testigo contenido en la enumeración" % label)
	if result.witnesses.size() == 2:
		_expect(result.witnesses[0] != result.witnesses[1], "%s · proyecciones distintas" % label)
	return result


func _enumerate(states: Array[Deduction.State], premises: Array[Dictionary], index: int,
		model: Dictionary, projections: Array[Dictionary]) -> void:
	if index == states.size():
		for premise: Dictionary in premises:
			if not _matches(model, premise):
				return
		var projection: Dictionary = {}
		for state: Deduction.State in states:
			if state.included_board:
				var id: String = state.fixture.state().id
				projection[id] = model[id]
		if not projections.has(projection):
			projections.append(projection)
		return
	var current: Deduction.State = states[index]
	var state_id: String = current.fixture.state().id
	var cells: Array = current.fixture.scenario().cells
	for a: Dictionary in cells:
		for b: Dictionary in cells:
			if not a.occupiable or not b.occupiable:
				continue
			if current.included_board and (a.row == b.row or a.column == b.column):
				continue
			model[state_id] = {SUSPECTS[0]: a.id, SUSPECTS[1]: b.id}
			_enumerate(states, premises, index + 1, model, projections)


func _matches(model: Dictionary, premise: Dictionary) -> bool:
	if premise.kind == "cells":
		return premise.cells.has(model[premise.position[0]][premise.position[1]])
	var origin: String = model[premise.from[0]][premise.from[1]]
	var destination: String = model[premise.to[0]][premise.to[1]]
	match premise.kind:
		"pairs":
			return premise.pairs.has([origin, destination])
		"distance":
			if premise.graph_state == "CLOSED" and destination == "B3" and origin != "B3":
				return false
			var steps: int = SHORTEST[origin].get(destination, -1)
			return steps >= premise.minimum and (premise.maximum == -1 or steps <= premise.maximum)
		"route":
			var route: Array = premise.cells
			for index: int in range(1, route.size()):
				if not STEPS.has([route[index - 1], route[index]]):
					return false
			return route.front() == origin and route.back() == destination
	return false


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T04 ", label)
