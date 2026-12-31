extends SceneTree
## Banco DEV de seis tableros. -- --viewer abre el tablero provisional con sus pistas.

const Movements = preload("res://tests/support/mis001_movements.gd")
const Deduction = preload("res://src/domain/deduction/public_deduction.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")
const Graph = preload("res://src/domain/spatial/spatial_graph.gd")
const Draft = preload("res://src/application/investigation/board_draft.gd")
const Board = preload("res://src/presentation/screens/provisional_board.gd")
const GEOMETRY: String = "res://tests/fixtures/mis001_candidate_9x9.json"
const CASE: String = "res://tests/fixtures/mis001_f4_t02.json"

var _case: Dictionary
var _states: Array[Deduction.State] = []
var _failures: int
var _checks: int
var _clues: RichTextLabel


func _initialize() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(GEOMETRY))
	_case = JSON.parse_string(FileAccess.get_file_as_string(CASE))
	source.scenario.id = _case.scenario_id
	source.scenario.version = _case.version
	for index: int in range(_case.states.size()):
		var entry: Dictionary = _case.states[index]
		source.state = {"id": entry.id, "ordinal": index, "minute": entry.minute}
		source.board.id = "BOARD-" + entry.id
		source.board.scenario_id = _case.scenario_id
		source.board.state_id = entry.id
		var parsed: Schema.Result = Schema.new().fixture(source)
		_expect(parsed.ok(), "contrato público de %s (%s %s)" % [entry.id, parsed.code, parsed.path])
		if parsed.ok():
			_states.append(Deduction.State.new(parsed.fixture))
	_expect(_states.size() == 6, "seis tableros")
	if _failures > 0:
		quit(1)
		return
	if "--viewer" in OS.get_cmdline_user_args():
		_show_viewer.call_deferred()
		return
	_check_deduction()
	_check_spatial_observations()
	if _failures == 0:
		print("PASS F4-T02 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		push_error("F4-T02: " + label)


func _cells(state: String, suspect: String, allowed: Array) -> Dictionary:
	return {"kind": "cells", "position": [state, suspect], "cells": allowed}


func _premises(omitted: String = "", linked: bool = true, anchor: bool = true) -> Array[Dictionary]:
	var premises: Array[Dictionary] = []
	for entry: Dictionary in _case.states:
		if entry.id == omitted:
			continue
		for clue: Dictionary in entry.clues:
			premises.append(_cells(entry.id, clue.suspect, clue.cells))
	var collected: Dictionary = _case.observations.collection
	if anchor and collected.state != omitted:
		premises.append(_cells(collected.state, collected.anchor.suspect, collected.anchor.cells))
	var call_evidence: Dictionary = _case.observations.e05_signal
	var interior: Array[String] = []
	for cell: Dictionary in _states[4].fixture.scenario().cells:
		if cell.occupiable and cell.room_id in call_evidence.room_ids:
			interior.append(cell.id)
	premises.append(_cells(call_evidence.state, call_evidence.suspect, interior))
	var continuity: Dictionary = _case.observations.continuity
	if linked and not omitted in continuity.states:
		var route: Array = continuity.original_route
		for index: int in range(_case.states[3].clues.size()):
			var first: Dictionary = _case.states[3].clues[index]
			var second: Dictionary = _case.states[4].clues[index]
			var pairs: Array[Array] = []
			for from_cell: String in first.cells:
				for to_cell: String in second.cells:
					if (from_cell == route[0]) == (to_cell == route[1]):
						pairs.append([from_cell, to_cell])
			premises.append({
				"kind": "pairs", "from": [continuity.states[0], first.suspect],
				"to": [continuity.states[1], first.suspect], "pairs": pairs,
			})
	premises.append_array(Movements.compile(_case.states, _case.observations.movement,
		_states[0].fixture, omitted))
	return premises


func _solve(premises: Array) -> Deduction.Result:
	var typed: Array[Dictionary] = []
	typed.assign(premises)
	return Deduction.new().solve(_states, typed, 5000)


func _check_deduction() -> void:
	var full: Array[Dictionary] = _premises()
	var result: Deduction.Result = _solve(full)
	_expect(result.outcome == Deduction.Outcome.ONE, "48 posiciones únicas: " + result.diagnostic)
	if result.outcome != Deduction.Outcome.ONE:
		return
	var witness: Dictionary = result.witnesses[0]
	print("E01–E06 ONE · %d nodos" % result.visited_nodes)
	for state: Deduction.State in _states:
		var id: String = state.fixture.state().id
		var placed: Dictionary = witness[id]
		var rules: Rules = Rules.new(state.fixture)
		_expect(placed.size() == 8 and rules.assess(placed).is_complete(), id + " completo")
		var spare: String = _spare_cell(state, placed)
		_expect(not spare.is_empty(), id + " admite la ficha opcional")
		for status: String in ["alive", "dead", "unknown"]:
			_expect(rules.assess(placed, {
				"location_cell_id": spare, "life_status": status,
			}).is_complete(), id + " hipótesis de víctima " + status)
		print("%s %s" % [id, JSON.stringify(placed)])
	for entry: Dictionary in _case.states:
		var opposite: Dictionary = _cells(entry.id, entry.omission.suspect, [entry.omission.alternative_cell])
		_expect(_solve(full + [opposite]).outcome == Deduction.Outcome.ZERO,
			entry.id + " excluye la alternativa con toda la evidencia")
		var control: Deduction.Result = _solve(_premises(entry.id) + [opposite])
		_expect(control.outcome == Deduction.Outcome.MULTIPLE or control.outcome == Deduction.Outcome.ONE,
			entry.id + " omisión admite el contraejemplo: " + control.diagnostic)
		print("Omitir %s · %s · %s" % [entry.id, entry.omission.alternative_cell,
			Deduction.Outcome.keys()[control.outcome]])
	_expect(_solve(_premises("", false)).outcome == Deduction.Outcome.MULTIPLE,
		"sin cruce de tramos quedan dos asignaciones")
	_expect(_solve(_premises("", true, false)).outcome == Deduction.Outcome.MULTIPLE,
		"sin ancla de identidad ambos recorridos son intercambiables")
	var later: Dictionary = witness["E05"]
	var crossed: Array[Dictionary] = _premises("", true, false)
	var carrier: String = _case.observations.collection.anchor.suspect
	crossed.append(_cells("E05", carrier, [later[carrier]]))
	var backward: Deduction.Result = _solve(crossed)
	_expect(backward.outcome == Deduction.Outcome.ONE and backward.witnesses == result.witnesses,
		"el destino posterior reproduce la recogida anterior")


func _spare_cell(state: Deduction.State, placed: Dictionary) -> String:
	var rules: Rules = Rules.new(state.fixture)
	for cell: Dictionary in state.fixture.scenario().cells:
		if rules.assess(placed, {"location_cell_id": cell.id, "life_status": "unknown"}).is_complete():
			return cell.id
	return ""


func _check_spatial_observations() -> void:
	var fixture: RefCounted = _states[4].fixture
	var scenario: Dictionary = fixture.scenario()
	var graph: Graph = Graph.new(fixture)
	var library: Dictionary = _case.observations.library
	var by_id: Dictionary = {}
	for cell: Dictionary in scenario.cells:
		by_id[cell.id] = cell
	var exits: Array[Array] = []
	for edge: Dictionary in scenario.edges:
		if edge.traversal_allowed and by_id[edge.from_cell].room_id == "Z01" \
				and by_id[edge.to_cell].room_id != "Z01":
			exits.append([edge.from_cell, edge.to_cell])
	_expect(exits.size() == library.doors.size(), "inventario cerrado de accesos a biblioteca")
	for door: Array in library.doors:
		_expect(door in exits and graph.shortest_distance(door[1], door[0]) == 1,
			"paso bidireccional " + str(door))
	for segment: Dictionary in library.segments:
		var route: Array[String] = []
		route.assign(segment.route)
		_expect(graph.route_length(route) == route.size() - 1, segment.name)
	_expect(graph.shortest_distance("D5", "E4") == 2,
		"existe contacto entre puestos si se pierde cobertura; el plano solo no descarta intercambio")
	var cuts: Dictionary = library.cuts
	_expect(
		cuts.start < 0 and cuts.entry > 0 and cuts.entry < cuts.live
			and cuts.delivery > 0 and cuts.delivery < cuts.live and cuts.exit < cuts.return and cuts.return < cuts.discovery,
		"orden documentado de recogida, cruces, entregas y hallazgo")
	for point: String in ["E3-E4", "F2-G2"]:
		_expect(_covers(library.coverage, point, cuts.start, cuts.discovery),
			"cobertura sin huecos en " + point)
	_expect(_covers(library.coverage, "E4", 0, cuts.entry), "seguimiento desde recogida hasta entrada")
	_expect(_covers(library.coverage, "E4", cuts.exit, cuts.return), "seguimiento hasta devolución")
	_expect(_covers(library.coverage, "D5-C5", 8, cuts.delivery), "continuidad del tramo de la copia")
	var without_dining: Array = library.coverage.filter(
		func(record: Dictionary) -> bool: return record.id != "OBS-M")
	_expect(not _covers(without_dining, "F2-G2", cuts.start, cuts.discovery),
		"quitar la observación deja abierto el acceso por comedor")
	for removed: String in ["OBS-TER", "OBS-HUG", "OBS-BEA"]:
		var incomplete: Array = library.coverage.filter(
			func(record: Dictionary) -> bool: return record.id != removed)
		_expect(not _covers(incomplete, "E3-E4", cuts.start, cuts.discovery),
			"sin un turno queda un hueco en la puerta del salón " + removed)
	_expect(graph.shortest_distance("H1", "F6") > 0
		and graph.shortest_distance("F6", "H2") > 0
		and graph.shortest_distance("H2", "H1") > 0, "trayectos del relevo y del segundo testigo transitables")
	_expect(_exit_holders([]) == ["original"], "cadena completa: una sola persona puede salir con original")
	for gap: String in ["salon", "initial", "dining"]:
		_expect(_exit_holders([gap]).size() > 1, "sin cobertura " + gap + " reaparece un intercambio")

	for frame: Dictionary in library.visibility.exit_samples:
		var observer: Vector2 = _point(library.visibility.observer)
		_expect(_clear_line(observer, _point(frame.ribbon), scenario, by_id),
			"la cinta pasa por el hueco de ambas puertas")
		_expect(not _clear_line(observer, _point(frame.face), scenario, by_id),
			"la jamba ocluye la cara durante el cruce")


func _covers(records: Array, point: String, start: int, end: int) -> bool:
	var intervals: Array = records.filter(func(record: Dictionary) -> bool: return point in record.points)
	intervals.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.from_second < b.from_second)
	var next: int = start
	for record: Dictionary in intervals:
		if record.from_second > next:
			break
		next = maxi(next, record.to_second)
	return next >= end


func _exit_holders(gaps: Array) -> Array:
	# Roles móviles. El residente puede recibir el objeto dentro, pero sigue en Z01 al hallazgo.
	var roles: Array[String] = ["original", "copia", "tercero"]
	var holders: Array[String] = []
	for entrant: String in roles:
		if entrant != "original" and "salon" not in gaps:
			continue  # Teresa sigue la recogida y la entrada desde su puesto.
		for candidate: String in roles:
			# Un intercambio interior requiere coincidir dentro y poder salir.
			var already_inside: bool = candidate == "tercero" and "initial" in gaps
			var unobserved_crossing: bool = "dining" in gaps or "salon" in gaps
			if candidate != entrant and not already_inside and not unobserved_crossing:
				continue
			if candidate not in holders:
				holders.append(candidate)
	return holders


func _point(values: Array) -> Vector2:
	return Vector2(values[0], values[1])


func _clear_line(origin: Vector2, target: Vector2, scenario: Dictionary, cells: Dictionary) -> bool:
	for edge: Dictionary in scenario.edges:
		if edge.boundary_kind != "wall":
			continue
		var first: Dictionary = cells[edge.from_cell]
		var second: Dictionary = cells[edge.to_cell]
		var corner: Vector2 = Vector2(maxi(first.column, second.column), maxi(first.row, second.row))
		var tangent: Vector2 = Vector2.DOWN if first.row == second.row else Vector2.RIGHT
		if Geometry2D.segment_intersects_segment(origin, target, corner, corner + tangent) != null:
			return false
	return true


func _show_viewer() -> void:
	root.title = "MIS-001 · revisión espacial de F4-T02"
	root.size = Vector2i(1420, 800)
	var split: HSplitContainer = HSplitContainer.new()
	root.add_child(split)
	split.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var drafts: Array[Draft] = []
	for state: Deduction.State in _states:
		drafts.append(Draft.new(state.fixture))
	var board: Board = Board.new(drafts)
	board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	split.add_child(board)
	_clues = RichTextLabel.new()
	_clues.custom_minimum_size.x = 365
	_clues.bbcode_enabled = true
	split.add_child(_clues)
	board.moment_changed.connect(_show_clues)
	_show_clues(0)
	if "--viewer-smoke" in OS.get_cmdline_user_args():
		for index: int in range(6):
			board.select_moment(index)
			_expect(_clues.text.begins_with("[b]E0%d" % (index + 1)), "selector del visor")
		if _failures == 0:
			print("PASS visor F4-T02 (%d)" % _checks)
		quit(0 if _failures == 0 else 1)


func _show_clues(index: int) -> void:
	var entry: Dictionary = _case.states[index]
	var fixture: RefCounted = _states[index].fixture
	var lines: Array[String] = ["[b]%s · %s[/b]" % [entry.id, entry.label], entry.source, ""]
	for clue: Dictionary in entry.clues:
		lines.append("%s · %s" % [fixture.character_name(clue.suspect), clue.observation])
		lines.append("  %s" % ", ".join(clue.cells))
	if entry.id in ["E04", "E05"]:
		var obs: Dictionary = _case.observations
		lines.append("")
		lines.append(obs.collection.source)
		lines.append("%s · %s" % [fixture.character_name(obs.collection.anchor.suspect),
			", ".join(obs.collection.anchor.cells)])
		lines.append(obs.continuity.source)
		lines.append("Original: trayecto de E4 a E4. Copia: depósito D5 → C5 antes del siguiente aviso.")
		if entry.id == "E05":
			lines.append("20:47 · Beatriz responde en directo al avisador de las menciones.")
			lines.append("Sólo los puestos de salón y despacho están conectados al avisador.")
	for movement: Dictionary in _case.observations.movement:
		if entry.id in [movement.from, movement.to]:
			lines.append("")
			lines.append("%s → %s · %s" % [movement.from, movement.to, movement.label])
	_clues.text = "\n".join(lines)
