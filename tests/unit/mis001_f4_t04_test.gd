extends SceneTree
## Comprobador DEV. La puerta de aceptación es distinta de la prueba de regresión.

const Movements = preload("res://tests/support/mis001_movements.gd")
const Deduction = preload("res://src/domain/deduction/public_deduction.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Graph = preload("res://src/domain/spatial/spatial_graph.gd")
const MANIFEST: String = "res://tests/fixtures/mis001_f4_t04_manifest.json"
const GEOMETRY: String = "res://tests/fixtures/mis001_candidate_9x9.json"
const SPATIAL: String = "res://tests/fixtures/mis001_f4_t02.json"
const DOSSIER: String = "res://tests/fixtures/mis001_f4_t03.json"
const OBSERVATIONS: String = "res://tests/fixtures/mis001_f4_t04_observations.json"
const CROSSINGS: Array[String] = [
	"collection", "salon_entry_count", "salon_early", "salon", "salon_exit_count",
	"salon_closure", "salon_late", "dining", "discovery_entry",
]
const RETURN_TRACE: Array[String] = [
	"ribbon", "ribbon_exit", "return_post", "return_continuous", "return_no_exchange",
]

var _states: Array[Deduction.State] = []
var _spatial: Dictionary
var _observations: Dictionary
var _dossier: Dictionary
var _bound: Dictionary = {}
var _checks: int
var _failures: int


func _initialize() -> void:
	var seal: Dictionary = _json(MANIFEST)
	for path: String in [GEOMETRY, SPATIAL, DOSSIER, OBSERVATIONS]:
		var expected: String = seal.sources.get(path.trim_prefix("res://"), "")
		_expect(not expected.is_empty() and FileAccess.get_sha256(path) == expected, "sello íntegro " + path)
	if _failures > 0:
		quit(1)
		return
	_spatial = _json(SPATIAL)
	_observations = _json(OBSERVATIONS)
	_dossier = _json(DOSSIER)
	_bind_public(_dossier)
	_load_states()
	if _failures > 0:
		quit(1)
		return

	var solved: Deduction.Result = _solve(_premises())
	_expect(solved.outcome == Deduction.Outcome.ONE, "48 posiciones determinadas")
	if solved.outcome != Deduction.Outcome.ONE:
		quit(1)
		return
	var candidate: Dictionary = solved.witnesses[0]
	_check_e05_positions(candidate)
	_check_e06_positions(candidate)
	_check_custody_sources(candidate)
	_check_movements()
	var custody: Array[String] = _exit_carriers(candidate, false, false)
	_expect(custody.size() == 1, "un portador de salida con los registros completos")
	_expect(_exit_carriers(candidate, true, false).size() > 1, "sin cobertura de comedor hay otra salida")
	_expect(_exit_carriers(candidate, false, true).size() > 1, "sin seguimiento de salón reaparece el intercambio")
	var copy: String = _occupant(candidate["E04"], _spatial.observations.collection.copy_pickup)
	var swapped: Dictionary = _cell("E05", copy, [_spatial.observations.collection.original_pickup])
	_expect(_solve(_premises() + [swapped]).outcome == Deduction.Outcome.ZERO,
		"el portador de la copia no puede ocupar la salida observada con continuidad")
	var open_track: Deduction.Result = _solve(_premises("", false) + [swapped])
	_expect(open_track.outcome in [Deduction.Outcome.ONE, Deduction.Outcome.MULTIPLE],
		"quitar la continuidad permite un intercambio que respeta las demás posiciones")
	_check_impact_view()
	var crimes: Array[Dictionary] = _criminal_histories(candidate, custody, [])
	_expect(crimes.size() == 1 and crimes[0].kind == "homicide", "una sola autoría, método e intervalo")
	var no_sequence: Array[Dictionary] = _criminal_histories(candidate, custody,
		["response_marina", "response_teresa", "deliberate_contact", "collapse", "other_collapse", "medical_link"])
	var prior_visitor: String = _dossier.dialogues.HUG.character
	_expect(no_sequence.any(func(row: Dictionary) -> bool:
		return row.kind == "homicide" and row.actor == prior_visitor and row.window == "before"),
		"al retirar las referencias al impacto reaparece la visita anterior")
	var no_gesture: Array[Dictionary] = _criminal_histories(candidate, custody, ["deliberate_contact"])
	_expect(no_gesture.any(func(row: Dictionary) -> bool: return row.kind == "accident"),
		"Teresa corrobora la caída, y sin el gesto observado sigue siendo posible un accidente")
	var no_link: Array[Dictionary] = _criminal_histories(candidate, custody, ["medical_link"])
	_expect(no_link.size() > 1, "sin nexo causal no basta observar el gesto")
	_expect(_criminal_histories(candidate, _exit_carriers(candidate, true, false), []).size() > 1,
		"la secuencia sin custodia no identifica al autor")
	var relevant: int = _check_omissions()
	_expect(relevant == 6, "los seis cortes cambian una deducción narrativa")
	if crimes.size() == 1:
		print("CRIMINAL ONE · impacto en Z01 · 20:46 incluido, 20:47 excluido")

	# La verdad no interviene en la búsqueda ni en la clasificación anterior.
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--private="):
			_compare_private(argument.trim_prefix("--private="), seal, candidate, crimes)
	if _failures > 0:
		quit(1)
		return
	if "--require-unique" in OS.get_cmdline_user_args() and (crimes.size() != 1 or relevant != 6):
		print("F4-T04 BLOCKED · unicidad criminal y controles de omisión incumplidos")
		quit(2)
		return
	print("PASS F4-T04 (%d) · controles DEV satisfechos" % _checks)
	quit(0)


func _supports(ids: Array[String], excluded: String = "") -> bool:
	return ids.all(func(id: String) -> bool: return id != excluded and _bound.has(id))


func _check_custody_sources(candidate: Dictionary) -> void:
	var overwritten: String = _occupant(candidate["E04"], _spatial.observations.collection.copy_pickup)
	var swapped: Dictionary = _cell("E05", overwritten, [_spatial.observations.collection.original_pickup])
	for source: String in ["salon_early", "salon", "salon_late", "dining", "return_continuous", "return_no_exchange"]:
		var evidence: Array[Dictionary] = _premises("", true, true, "", source)
		var alternate: Deduction.Result = _solve(evidence + [swapped])
		_expect(alternate.outcome in [Deduction.Outcome.ONE, Deduction.Outcome.MULTIPLE],
			"al retirar sólo esta observación reaparece el segundo portador: " + source)
	var visibility: Dictionary = _spatial.observations.library.visibility.salon
	for marker: Array in visibility.threshold:
		_expect(_can_see(_point(visibility.early), _point(marker))
			and _can_see(_point(visibility.late), _point(marker)),
			"línea de visión de los dos puestos del salón hacia el vano")
	for marker: Array in visibility["return"]:
		_expect(_can_see(_point(visibility.early), _point(marker)),
			"desde F6 se ve el tramo del portador hasta E4")
	_expect(not _reader_at_a1(candidate).is_empty() and _bound.has("a1_denial"),
		"la entrega y la lectura en A1 permiten contrastar la declaración")
	_expect(_reader_at_a1(candidate, "a1_read").is_empty(),
		"la sola posición en A1 no acredita que se leyera la nota")
	print("CUSTODIA · cruce, relevos y retorno trazados a observaciones positivas")


func _check_movements() -> void:
	for movement: Dictionary in _spatial.observations.movement:
		var remaining: Deduction.Result = _solve(_premises("", true, true, movement.id))
		_expect(remaining.outcome == Deduction.Outcome.MULTIPLE,
			"quitar la pista temporal resta una deducción " + movement.id)
		print("MOVIMIENTO %s · %s → %s · %s" % [movement.id, movement.from, movement.to,
			Deduction.Outcome.keys()[remaining.outcome]])


func _check_e05_positions(candidate: Dictionary) -> void:
	var call_evidence: Dictionary = _spatial.observations.e05_signal
	var evidence: Dictionary = _observations.observations
	var library: Dictionary = _spatial.observations.library
	var track: Dictionary = _spatial.observations.continuity
	var elapsed: int = int(_spatial.states[4].minute - _spatial.states[3].minute) * 60
	_expect(call_evidence.state == "E05" and call_evidence.second == elapsed and call_evidence.second == library.cuts.exit
		and evidence.e05_answer.second == call_evidence.second and evidence.e05_clock.second == call_evidence.second,
		"la respuesta contemporánea corresponde al mismo instante de E05 y del cruce")
	_expect(track.copy_delivery.second == library.cuts.delivery
		and track.copy_delivery.second < call_evidence.second, "el depósito de la copia precede al corte")
	var copy_carrier: String = _occupant(candidate["E04"], track.copy_delivery.route[0])
	var destination: String = track.copy_delivery.route[1]
	var inside: String = candidate[call_evidence.state][call_evidence.suspect]
	_expect(candidate[call_evidence.state][copy_carrier] == destination and inside == "B7",
		"el aviso y las alternativas públicas fijan B7 y C5")
	var reversed: Array[Dictionary] = [
		_cell(call_evidence.state, call_evidence.suspect, [destination]),
		_cell(call_evidence.state, copy_carrier, [inside]),
	]
	_expect(_solve(_premises() + reversed).outcome == Deduction.Outcome.ZERO,
		"el contraejemplo de QA contradice la respuesta contemporánea sincronizada")
	var without_signal: Array[Dictionary] = _premises("", true, false)
	_expect(_solve(without_signal).outcome == Deduction.Outcome.MULTIPLE,
		"sin el aviso reaparecen dos posiciones compatibles")
	var restored: Deduction.Result = _solve(without_signal + reversed)
	_expect(restored.outcome == Deduction.Outcome.ONE
		and restored.witnesses[0][call_evidence.state].get(call_evidence.suspect) == destination,
		"se reproduce el intercambio de puestos de QA manteniendo la custodia")
	print("E05 · B7/C5 determinados por la llamada de servicio; contraejemplo reproducido sin ella")


func _check_e06_positions(candidate: Dictionary) -> void:
	var discovery: Dictionary = _observations.observations.discovery_cut
	var library: Dictionary = _spatial.observations.library
	var elapsed: int = int(_spatial.states[5].minute - _spatial.states[3].minute) * 60
	_expect(discovery.state == _spatial.states[5].id and discovery.second == elapsed
		and discovery.second == library.cuts.discovery,
		"la primera observación del parte corresponde al corte del auxilio")
	var door: Array = library.doors[1]
	var teresa: String = _dossier.dialogues.HALL.character
	_expect(candidate[discovery.state][teresa] == door[1],
		"Teresa aún ocupa el lado del comedor al observar Marina el objeto")
	var already_inside: Dictionary = _cell(discovery.state, teresa, [door[0]])
	_expect(_solve(_premises() + [already_inside]).outcome == Deduction.Outcome.ZERO,
		"situar a Teresa en el lado interior en E06 contradice el corte")
	print("E06 · parte y tablero sitúan a Marina dentro y a Teresa en el lado del comedor")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		push_error("F4-T04: " + label)


func _json(path: String) -> Dictionary:
	return JSON.parse_string(FileAccess.get_file_as_string(path))


func _bind_public(dossier: Dictionary) -> void:
	var reachable: Dictionary = {}
	var changed: bool = true
	while changed:
		changed = false
		for action: Dictionary in dossier.actions:
			if action.kind == "puzzle":
				continue
			if not action.needs.all(func(fact: String) -> bool: return reachable.has(fact)):
				continue
			for fact: String in action.gives:
				if not reachable.has(fact):
					reachable[fact] = []
					changed = true
				if action.source not in reachable[fact]:
					reachable[fact].append(action.source)
	for id: String in _observations.observations:
		var record: Dictionary = _observations.observations[id]
		var source: Dictionary = dossier.artifacts.get(record.source, dossier.dialogues.get(record.source, {}))
		var seen: bool = record.source in reachable.get(record.fact, [])
		var quoted: bool = source.get("lines", []).any(
			func(line: String) -> bool: return line.contains(record.quote))
		_expect(seen and quoted, "observación alcanzable y atribuida " + id)
		if seen and quoted:
			_bound[id] = true
	for pack: Dictionary in dossier.packs:
		_expect(pack.source in reachable.get(pack.evidence, []), "paquete espacial alcanzable " + pack.id)


func _load_states() -> void:
	var source: Dictionary = _json(GEOMETRY)
	source.scenario.id = _spatial.scenario_id
	source.scenario.version = _spatial.version
	for index: int in range(_spatial.states.size()):
		var entry: Dictionary = _spatial.states[index]
		source.state = {"id": entry.id, "ordinal": index, "minute": entry.minute}
		source.board.id = "BOARD-" + entry.id
		source.board.scenario_id = _spatial.scenario_id
		source.board.state_id = entry.id
		var loaded: Schema.Result = Schema.new().fixture(source)
		_expect(loaded.ok(), "contrato " + entry.id)
		if loaded.ok():
			_states.append(Deduction.State.new(loaded.fixture))


func _cell(state: String, person: String, allowed: Array) -> Dictionary:
	return {"kind": "cells", "position": [state, person], "cells": allowed}


func _premises(omit: String = "", keep_tracks: bool = true, keep_signal: bool = true, skip_movement: String = "", skip_observation: String = "") -> Array[Dictionary]:
	var premises: Array[Dictionary] = []
	for state: Dictionary in _spatial.states:
		if state.id != omit:
			for clue: Dictionary in state.clues:
				premises.append(_cell(state.id, clue.suspect, clue.cells))
	var observation: Dictionary = _spatial.observations.collection
	if _bound.has("prep_anchor"):
		premises.append(_cell(observation.state, observation.anchor.suspect, observation.anchor.cells))
	var call_evidence: Dictionary = _spatial.observations.e05_signal
	if keep_signal and _bound.has("e05_answer") and _bound.has("e05_clock") \
			and _bound.has("e05_wiring") and _bound.has("e05_terrace"):
		var permitted: Array[String] = []
		for cell: Dictionary in _states[4].fixture.scenario().cells:
			if cell.occupiable and cell.room_id in call_evidence.room_ids:
				permitted.append(cell.id)
		premises.append(_cell(call_evidence.state, call_evidence.suspect, permitted))
	# El original sí se observa en los dos cortes. El depósito de la copia
	# acredita su llegada a C5 antes de E05 y no genera una premisa de posición.
	if keep_tracks and _supports(CROSSINGS, skip_observation) \
			and _supports(RETURN_TRACE, skip_observation) and _bound.has("terrace"):
		var track: Dictionary = _spatial.observations.continuity
		var open_cells: Array[String] = []
		for cell: Dictionary in _states[3].fixture.scenario().cells:
			if cell.occupiable:
				open_cells.append(cell.id)
		var route: Array = track.original_route
		for index: int in range(_spatial.states[3].clues.size()):
			var first: Dictionary = _spatial.states[3].clues[index]
			var second: Dictionary = _spatial.states[4].clues[index]
			var start: Array = open_cells if omit == track.states[0] else first.cells
			var finish: Array = open_cells if omit == track.states[1] else second.cells
			var pairs: Array[Array] = []
			for origin: String in start:
				for destination: String in finish:
					if (origin == route[0]) == (destination == route[1]):
						pairs.append([origin, destination])
			premises.append({"kind": "pairs", "from": [track.states[0], first.suspect],
				"to": [track.states[1], first.suspect], "pairs": pairs})
	var movements: Array = _spatial.observations.movement.filter(
		func(rule: Dictionary) -> bool: return _bound.has(rule.id) and rule.id != skip_movement)
	if _bound.has("discovery_cut"):
		premises.append_array(_discovery_premises())
	premises.append_array(Movements.compile(_spatial.states, movements, _states[0].fixture, omit))
	return premises


func _discovery_premises() -> Array[Dictionary]:
	var discovery: Dictionary = _observations.observations.discovery_cut
	var door: Array = _spatial.observations.library.doors[1]
	var library_cells: Array[String] = []
	for cell: Dictionary in _states[0].fixture.scenario().cells:
		if cell.occupiable and cell.room_id == "Z01":
			library_cells.append(cell.id)
	return [
		_cell(discovery.state, _dossier.dialogues.MAR.character, library_cells),
		_cell(discovery.state, _dossier.dialogues.HALL.character, [door[1]]),
	]


func _solve(premises: Array) -> Deduction.Result:
	var typed: Array[Dictionary] = []
	typed.assign(premises)
	return Deduction.new().solve(_states, typed, 5000)


func _occupant(positions: Dictionary, cell_id: String) -> String:
	for person: String in positions:
		if positions[person] == cell_id:
			return person
	return ""


func _exit_carriers(candidate: Dictionary, omit_dining: bool, omit_salon: bool) -> Array[String]:
	var plan: Dictionary = _states[4].fixture.scenario()
	var rooms: Dictionary = {}
	for cell: Dictionary in plan.cells:
		rooms[cell.id] = cell.room_id
	var exits: Array[String] = []
	for edge: Dictionary in plan.edges:
		if edge.traversal_allowed and rooms[edge.from_cell] == "Z01" and rooms[edge.to_cell] != "Z01":
			exits.append("%s-%s" % [edge.from_cell, edge.to_cell])
	exits.sort()
	_expect(exits == ["E3-E4", "F2-G2"], "todos los pasos transitables están inventariados")
	var collected: Dictionary = _spatial.observations.collection
	var original: String = _occupant(candidate["E04"], collected.original_pickup)
	var copy: String = _occupant(candidate["E04"], collected.copy_pickup)
	_expect(not original.is_empty() and not copy.is_empty(), "posesión inicial separada")
	if not omit_salon:
		_expect(_bound.has("collection") and _bound.has("ribbon") and _bound.has("ribbon_exit"),
			"seguimiento del objeto y rasgo distinguible")
	# Si entra el portador y otro sale con el álbum, el portador inicial debe seguir dentro
	# o salir por un paso sin cobertura. Esto no exige que Hugo acierte al decir que no había nadie.
	var allowed_discovery: Array[String] = [_dossier.dialogues.HALL.character, _dossier.dialogues.MAR.character]
	var remaining: bool = false
	for person: String in candidate["E06"]:
		if person not in allowed_discovery and rooms[candidate["E06"][person]] == "Z01":
			remaining = true
	if not omit_dining and not omit_salon:
		_expect(_supports(CROSSINGS) and _supports(RETURN_TRACE),
			"la atribución exige conteo, relevos y observación continua con fuente")
		_expect(not remaining, "el corte del hallazgo descarta un tercero que siga dentro")
	var untracked_crossing: bool = omit_dining or omit_salon or not _supports(CROSSINGS)
	var carriers: Array[String] = [original]
	for person: String in candidate["E05"]:
		if person != original and (remaining or untracked_crossing):
			carriers.append(person)
	return carriers


func _has(id: String, removed: Array) -> bool:
	return _bound.has(id) and id not in removed


func _criminal_histories(candidate: Dictionary, custody: Array[String], removed: Array) -> Array[Dictionary]:
	var cuts: Dictionary = _spatial.observations.library.cuts
	var evidence: Dictionary = _observations.observations
	var synchronized: bool = cuts.entry < cuts.live and cuts.live < cuts.impact \
		and cuts.impact == cuts.collapse and cuts.collapse < cuts.exit \
		and evidence.live_record.second == cuts.live and evidence.impact_clock.second == cuts.impact \
		and evidence.exit_clock.second == cuts.exit
	var fatal_contact: bool = synchronized and _has("live_record", removed) \
		and _has("response_marina", removed) and _has("response_teresa", removed) \
		and _has("collapse", removed) and _has("other_collapse", removed) \
		and _has("medical_link", removed)
	var intentional: bool = _has("deliberate_contact", removed) and _evaluate_cut("E05", candidate)
	var models: Array[Dictionary] = []
	if not fatal_contact:
		# El relato de la visita previa no es una constatación independiente de vida.
		var visitor: String = _dossier.dialogues.HUG.character
		var graph: Graph = Graph.new(_states[4].fixture)
		if graph.shortest_distance("E3", candidate["E04"][visitor]) >= 0:
			models.append({"kind": "homicide", "actor": visitor, "window": "before"})
		models.append({"kind": "accident", "actor": "", "window": "after"})
	if not fatal_contact or not intentional:
		models.append({"kind": "accident", "actor": "", "window": "during"})
	for person: String in custody:
		models.append({"kind": "homicide", "actor": person, "window": "during",
			"from_second": cuts.impact if fatal_contact else -1, "to_second": cuts.exit,
			"room": "Z01", "object": "sujetalibros"})
	return models


func _viewpoint(cell: String) -> Vector2:
	return Vector2(float(int(cell.substr(1)) - 1) + 0.52, float(cell.unicode_at(0) - 65) + 0.55)


func _point(values: Array) -> Vector2:
	return Vector2(values[0], values[1])


func _can_see(origin: Vector2, target: Vector2) -> bool:
	var plan: Dictionary = _states[4].fixture.scenario()
	var cells: Dictionary = {}
	for cell: Dictionary in plan.cells:
		cells[cell.id] = cell
	for edge: Dictionary in plan.edges:
		if edge.boundary_kind != "wall":
			continue
		var first: Dictionary = cells[edge.from_cell]
		var second: Dictionary = cells[edge.to_cell]
		var start: Vector2 = Vector2(maxi(first.column, second.column), maxi(first.row, second.row))
		var direction: Vector2 = Vector2.DOWN if first.row == second.row else Vector2.RIGHT
		if Geometry2D.segment_intersects_segment(origin, target, start, start + direction) != null:
			return false
	return true


func _check_impact_view() -> void:
	var visibility: Dictionary = _spatial.observations.library.visibility
	var second_observer: Vector2 = _point(visibility.impact.second_observer)
	_expect(_can_see(second_observer, _point(visibility.impact.live))
		and _can_see(second_observer, _point(visibility.impact.gesture))
		and not _can_see(second_observer, _point(visibility.impact.actor_face)),
		"desde H2 se observa el gesto sin identificar el rostro")
	var alternate_observer: Vector2 = _point(visibility.impact.observer_alternative)
	for frame: Dictionary in visibility.exit_samples:
		_expect(_can_see(alternate_observer, _point(frame.ribbon))
			and not _can_see(alternate_observer, _point(frame.face)),
			"la alternativa E05 conserva el relato presencial sobre la salida")


func _reader_at_a1(candidate: Dictionary, omitted_observation: String = "") -> String:
	if not _supports(["a1_handover", "a1_read"], omitted_observation):
		return ""
	return _occupant(candidate["E02"], "A1")


func _evaluate_cut(id: String, candidate: Dictionary) -> Variant:
	var plan: Dictionary = _states[4].fixture.scenario()
	var visibility: Dictionary = _spatial.observations.library.visibility
	match id:
		"E01":
			return _occupant(candidate[id], "H4")
		"E02":
			return _reader_at_a1(candidate)
		"E03":
			var position: String = candidate[id]["CH-002"]
			return plan.cells.any(func(cell: Dictionary) -> bool:
				return cell.id == position and cell.room_id == "Z03")
		"E04":
			return _occupant(candidate[id], _spatial.observations.collection.original_pickup)
		"E05":
			var observer: Vector2 = _viewpoint(candidate[id]["CH-005"])
			return _can_see(observer, _point(visibility.impact.live)) \
				and _can_see(observer, _point(visibility.impact.gesture)) \
				and not _can_see(observer, _point(visibility.impact.actor_face))
		"E06":
			var mark: Vector2 = _point(visibility.recovery.mark)
			var observer: Vector2 = _viewpoint(candidate[id]["CH-005"])
			return (observer - mark).dot(_point(visibility.recovery.normal)) > 0.0 \
				and _can_see(observer, mark)
	return null


func _check_omissions() -> int:
	var solved: Deduction.Result = _solve(_premises())
	var candidate: Dictionary = solved.witnesses[0]
	var relevant: int = 0
	for index: int in range(_observations.omissions.size()):
		var item: Dictionary = _observations.omissions[index]
		var probe: Dictionary = _spatial.states[index].omission
		var forced: Array[Dictionary] = [_cell(item.id, probe.suspect, [probe.alternative_cell])]
		if item.has("alternative_occupant"):
			var other: Dictionary = item.alternative_occupant
			forced.append(_cell(other.state, other.suspect, [other.cell]))
		_expect(_solve(_premises() + forced).outcome == Deduction.Outcome.ZERO,
			"la alternativa contradice todas las pistas " + item.id)
		var alternative: Deduction.Result = _solve(_premises(item.id) + forced)
		_expect(alternative.outcome in [Deduction.Outcome.ONE, Deduction.Outcome.MULTIPLE],
			"queda un contraejemplo al omitir " + item.id)
		var before: Variant = _evaluate_cut(item.id, candidate)
		var after: Variant = _evaluate_cut(item.id, alternative.witnesses[0]) if not alternative.witnesses.is_empty() else null
		var own_contribution: bool = after != null and before != after
		_expect(own_contribution, "cambia la deducción atribuida al corte " + item.id)
		if own_contribution:
			relevant += 1
		print("OMISION %s · %s · %s" % [item.id, Deduction.Outcome.keys()[alternative.outcome],
			"APORTA" if own_contribution else "REDUNDANCIA"])
	return relevant


func _compare_private(path: String, seal: Dictionary, candidate: Dictionary, crimes: Array[Dictionary]) -> void:
	var matches: bool = FileAccess.get_sha256(path) == seal.private_sha256
	_expect(matches, "sello de la referencia privada")
	if not matches:
		return
	var reference: Dictionary = _json(path)
	_expect(reference.id == seal.id and reference.placements == candidate, "posiciones coherentes con referencia")
	_expect(crimes.any(func(row: Dictionary) -> bool:
		return row.kind == "homicide" and row.actor == reference.crime.culprit \
			and row.room == reference.crime.location and row.from_second <= reference.crime.second_from_collection \
			and reference.crime.second_from_collection < row.to_second \
			and "golpe con el %s" % row.object == reference.crime.method),
		"la verdad prevista pertenece al conjunto de explicaciones")
	print("Comparación privada completada después de resolver")
