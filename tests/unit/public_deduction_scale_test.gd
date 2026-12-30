extends SceneTree

const Deduction = preload("res://src/domain/deduction/public_deduction.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const PATH: String = "res://tests/fixtures/mis001_candidate_9x9.json"
const MOBILE: String = "CH-002"
const MOBILE_CELLS: Array[String] = ["A3", "A4"]
const FIXED: Dictionary = {
	"CH-003": "B1", "CH-004": "C8", "CH-005": "D2", "CH-006": "E6",
	"CH-007": "F7", "CH-008": "G9", "CH-009": "H5",
}
# Distancia conocida por el rodeo A3–B3–B4–A4, y su inverso.
const CROSSING_STEPS: int = 3

var _solver: Deduction = Deduction.new()
var _cells: Dictionary = {}
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(PATH))
	for cell: Dictionary in source.scenario.cells:
		_cells[cell.id] = cell
	var states: Array[Deduction.State] = []
	for index: int in range(10):
		var state: Deduction.State = _state(source, "S%d" % index, index)
		if state == null:
			quit(1)
			return
		states.append(state)
	var six: Array[Deduction.State] = states.slice(0, 6)
	var eight: Array[Deduction.State] = states.slice(0, 8)
	var first_anchor: Dictionary = _unary("S0", MOBILE, ["A3"])
	var last_anchor: Dictionary = _unary("S7", MOBILE, ["A4"])
	var first: Dictionary = {"S0": "A3"}
	var last: Dictionary = {"S7": "A4"}
	var unique_forward: Deduction.Result = _compare("6-forward", six, _premises(6) + [first_anchor], first, 1)
	var unique_backward: Deduction.Result = _compare("8-backward", eight, _premises(8) + [last_anchor], last, 1)
	_expect(_same_prefix(unique_forward, unique_backward),
		"el ancla posterior deduce las mismas posiciones anteriores")
	_expect(unique_forward.visited_nodes == 1 and unique_backward.visited_nodes == 1,
		"propagación en ambos sentidos sin ramificar")
	var ambiguous: Array[Dictionary] = _premises(10)
	var multiple: Deduction.Result = _compare("10-multiple", states, ambiguous, {}, 2)
	_compare("10-zero", states, ambiguous + [first_anchor, _unary("S9", MOBILE, ["A3"])],
		{"S0": "A3", "S9": "A3"}, 0)
	_budget(states, ambiguous, multiple)
	_context(source, eight, last_anchor, unique_backward)
	_closed_door(source, six, first_anchor, unique_forward)
	_broad_domains(states)
	if _failures == 0:
		print("PASS F3-R04 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _state(source: Dictionary, id: String, ordinal: int, included: bool = true) -> Deduction.State:
	var data: Dictionary = source.duplicate(true)
	data.state = {"id": id, "ordinal": ordinal, "minute": ordinal * 10}
	data.board.id = "BOARD-" + id
	data.board.state_id = id
	var parsed: Schema.Result = Schema.new().fixture(data)
	_expect(parsed.ok(), "fixture público %s (%s %s)" % [id, parsed.code, parsed.path])
	return Deduction.State.new(parsed.fixture, included) if parsed.ok() else null


func _unary(state: String, suspect: String, allowed: Array) -> Dictionary:
	return {"kind": "cells", "position": [state, suspect], "cells": allowed}


func _distance(from: Array, to: Array, graph: String, minimum: int, maximum: int) -> Dictionary:
	return {"kind": "distance", "from": from, "to": to, "graph_state": graph,
		"minimum": minimum, "maximum": maximum}


func _premises(count: int, reverse: bool = false) -> Array[Dictionary]:
	var premises: Array[Dictionary] = []
	for index: int in range(count):
		var state: String = "S%d" % index
		premises.append(_unary(state, MOBILE, MOBILE_CELLS))
		for suspect: String in FIXED:
			# H6 comparte columna con E6 y queda descartada por exclusividad.
			var allowed: Array = ["H5", "H6"] if suspect == "CH-009" else [FIXED[suspect]]
			premises.append(_unary(state, suspect, allowed))
	for index: int in range(1, count):
		var earlier: Array = ["S%d" % (index - 1), MOBILE]
		var later: Array = ["S%d" % index, MOBILE]
		premises.append(_distance(later if reverse else earlier, earlier if reverse else later,
			"S0", CROSSING_STEPS, CROSSING_STEPS))
	return premises


func _same_prefix(first: Deduction.Result, second: Deduction.Result) -> bool:
	if first.witnesses.size() != 1 or second.witnesses.size() != 1:
		return false
	for state: String in first.witnesses[0]:
		if first.witnesses[0][state] != second.witnesses[0].get(state):
			return false
	return true


func _compare(label: String, states: Array[Deduction.State], premises: Array,
		anchors: Dictionary, expected: int) -> Deduction.Result:
	var reference: Array[Dictionary] = []
	_enumerate(states.size(), anchors, {}, reference)
	_expect(reference.size() == expected, "%s · número de proyecciones de referencia" % label)
	var typed_premises: Array[Dictionary] = []
	typed_premises.assign(premises)
	var result: Deduction.Result = _measure(label, states, typed_premises, 1000)
	var outcome: Deduction.Outcome = [Deduction.Outcome.ZERO, Deduction.Outcome.ONE, Deduction.Outcome.MULTIPLE][expected]
	_expect(result.outcome == outcome and result.diagnostic.is_empty(), "%s · resultado del CSP" % label)
	_expect(result.witnesses.size() == expected, "%s · número de testigos" % label)
	for witness: Dictionary in result.witnesses:
		_expect(reference.has(witness), "%s · testigo contrastado" % label)
	if result.witnesses.size() == 2:
		_expect(result.witnesses[0] != result.witnesses[1], "%s · testigos distintos" % label)
	return result


func _enumerate(count: int, anchors: Dictionary, prefix: Dictionary, results: Array[Dictionary]) -> void:
	var index: int = prefix.size()
	if index == count:
		results.append(prefix.duplicate())
		return
	var state: String = "S%d" % index
	for choice: String in MOBILE_CELLS:
		if anchors.has(state) and anchors[state] != choice:
			continue
		if index > 0 and prefix["S%d" % (index - 1)][MOBILE] == choice:
			continue
		for last_cell: String in ["H5", "H6"]:
			var board: Dictionary = FIXED.duplicate()
			board[MOBILE] = choice
			board["CH-009"] = last_cell
			if _legal(board):
				prefix[state] = board
				_enumerate(count, anchors, prefix, results)
				prefix.erase(state)


func _legal(board: Dictionary) -> bool:
	if board.size() != 8 or not board.has(MOBILE):
		return false
	for suspect: String in FIXED:
		if not board.has(suspect):
			return false
	var rows: Dictionary = {}
	var columns: Dictionary = {}
	for id: String in board.values():
		var cell: Dictionary = _cells.get(id, {})
		if cell.is_empty() or not cell.occupiable or rows.has(cell.row) or columns.has(cell.column):
			return false
		rows[cell.row] = true
		columns[cell.column] = true
	return true


func _budget(states: Array[Deduction.State], premises: Array[Dictionary], full: Deduction.Result) -> void:
	var short: Deduction.Result = _measure("10-one-witness-limit", states, premises, maxi(0, full.visited_nodes - 1))
	_expect(short.outcome == Deduction.Outcome.INDETERMINATE and short.diagnostic == "node_limit"
		and short.witnesses.size() == 1, "un testigo provisional no acredita unicidad")
	var empty: Deduction.Result = _measure("10-zero-budget", states, premises, 0)
	_expect(empty.outcome == Deduction.Outcome.INDETERMINATE and empty.diagnostic == "node_limit"
		and empty.visited_nodes == 0 and empty.witnesses.is_empty(), "presupuesto cero")


func _context(source: Dictionary, states: Array[Deduction.State], anchor: Dictionary,
		expected: Deduction.Result) -> void:
	var context: Deduction.State = _state(source, "CTX", 8, false)
	if context == null:
		return
	var premises: Array[Dictionary] = _premises(8, true)
	premises.append(anchor)
	premises.append(_unary("CTX", MOBILE, MOBILE_CELLS))
	for suspect: String in FIXED:
		premises.append(_unary("CTX", suspect, ["A3"]))
	var with_context: Array[Deduction.State] = states.duplicate()
	with_context.append(context)
	var result: Deduction.Result = _measure("8-with-context", with_context, premises, 1000)
	_expect(result.outcome == Deduction.Outcome.ONE and result.witnesses == expected.witnesses,
		"dos modelos de contexto dejan una sola proyección obligatoria")


func _closed_door(source: Dictionary, states: Array[Deduction.State], anchor: Dictionary,
		expected: Deduction.Result) -> void:
	var modified: Dictionary = source.duplicate(true)
	for edge: Dictionary in modified.scenario.edges:
		if [edge.from_cell, edge.to_cell] in [["B3", "B4"], ["B4", "B3"]]:
			edge.traversal_allowed = false
	var closed: Deduction.State = _state(modified, "CLOSED", 6, false)
	if closed == null:
		return
	var premises: Array[Dictionary] = _premises(6)
	premises.append(anchor)
	# Citar ambos grafos para el mismo par distingue sus distancias y su alcance.
	premises.append(_distance(["S0", MOBILE], ["S1", MOBILE], "CLOSED", 0, -1))
	var with_closed: Array[Deduction.State] = states.duplicate()
	with_closed.append(closed)
	var result: Deduction.Result = _measure("6-closed", with_closed, premises, 1000)
	_expect(expected.outcome == Deduction.Outcome.ONE and result.outcome == Deduction.Outcome.ZERO,
		"el cierre de B3–B4 impide cruzar del jardín a la terraza")


func _broad_domains(states: Array[Deduction.State]) -> void:
	var premises: Array[Dictionary] = []
	for index: int in range(1, states.size()):
		premises.append(_distance(["S0", MOBILE], ["S%d" % index, MOBILE], "S0", 0, 0))
	var result: Deduction.Result = _measure("10-broad", states, premises, 300)
	_expect(result.outcome == Deduction.Outcome.MULTIPLE and result.witnesses.size() == 2,
		"dos testigos sobre dominios completos y transiciones")
	_expect(result.witnesses.size() == 2 and result.witnesses[0] != result.witnesses[1],
		"modelos amplios con proyecciones distintas")
	for witness: Dictionary in result.witnesses:
		_expect(witness.size() == 10 and witness.has("S0"), "diez tableros proyectados")
		var anchor: String = witness.S0[MOBILE]
		for board: Dictionary in witness.values():
			_expect(_legal(board) and board[MOBILE] == anchor, "testigo amplio legal y transición de cero pasos")


func _measure(label: String, states: Array[Deduction.State], premises: Array[Dictionary],
		budget: int) -> Deduction.Result:
	var start: int = Time.get_ticks_usec()
	var result: Deduction.Result = _solver.solve(states, premises, budget)
	print("R04 %s outcome=%s nodes=%d budget=%d witnesses=%d ms=%.3f" % [
		label, Deduction.Outcome.keys()[result.outcome], result.visited_nodes, budget,
		result.witnesses.size(), (Time.get_ticks_usec() - start) / 1000.0])
	return result


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-R04 ", label)
