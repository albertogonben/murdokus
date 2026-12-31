extends SceneTree
## Expediente manual y banco DEV de las rutas de investigación de F4-T03.

const PATH: String = "res://tests/fixtures/mis001_f4_t03.json"
const SPATIAL: String = "res://tests/fixtures/mis001_f4_t02.json"
const Overlay = preload("res://src/domain/puzzles/overlay_session.gd")
const Comparison = preload("res://src/domain/puzzles/comparison_session.gd")
const OverlayView = preload("res://src/presentation/screens/overlay_prototype.gd")
const ComparisonView = preload("res://src/presentation/screens/comparison_prototype.gd")

var _case: Dictionary
var _spatial: Dictionary
var _actions: Dictionary[String, Dictionary] = {}
var _known: Dictionary = {}
var _menu: ItemList
var _body: RichTextLabel
var _checks: int
var _failures: int


func _initialize() -> void:
	_case = JSON.parse_string(FileAccess.get_file_as_string(PATH))
	_spatial = JSON.parse_string(FileAccess.get_file_as_string(SPATIAL))
	for action: Dictionary in _case.actions:
		_expect(not _actions.has(action.id), "ID único " + action.id)
		_actions[action.id] = action
	if "--viewer" in OS.get_cmdline_user_args():
		_show_viewer.call_deferred()
		return
	_check_sources()
	_check_routes()
	_check_puzzles()
	if _failures == 0:
		print("PASS F4-T03 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		push_error("F4-T03: " + label)


func _source(id: String) -> Dictionary:
	return _case.artifacts.get(id, _case.dialogues.get(id, {}))


func _available(action: Dictionary, known: Dictionary) -> bool:
	return action.needs.all(func(fact: String) -> bool: return known.has(fact))


func _discover(action: Dictionary, known: Dictionary) -> void:
	for fact: String in action.gives:
		known[fact] = true


func _reachable(disabled: Array) -> Dictionary:
	var known: Dictionary = {}
	var applied: Dictionary = {}
	var changed: bool = true
	while changed:
		changed = false
		for action: Dictionary in _actions.values():
			if action.id in disabled or applied.has(action.id) or not _available(action, known):
				continue
			applied[action.id] = true
			_discover(action, known)
			changed = true
	return known


func _ready_for(review: Dictionary, known: Dictionary) -> bool:
	return review.requires.all(func(fact: String) -> bool: return known.has(fact))


func _check_sources() -> void:
	var prohibited: RegEx = RegEx.new()
	prohibited.compile("cámar|fotograf|grabaci|cinemát|videogr|retrato")
	_expect(prohibited.search(JSON.stringify(_case).to_lower()) == null
		and prohibited.search(JSON.stringify(_spatial).to_lower()) == null,
		"el expediente y las pistas espaciales prescinden de soportes audiovisuales")
	var producers: Dictionary = {}
	for action: Dictionary in _actions.values():
		var artifact: Dictionary = _source(action.source)
		_expect(not artifact.is_empty() and not artifact.origin.is_empty()
			and artifact.lines.size() > 0, "origen y pieza legible " + action.id)
		_expect(not action.gives.is_empty() and not action.kind.is_empty(), "acción declarativa " + action.id)
		for fact: String in action.gives:
			producers[fact] = true
	for action: Dictionary in _actions.values():
		for fact: String in action.needs:
			_expect(producers.has(fact), "premisa con ruta " + fact)
	for review: Dictionary in _case.outcomes:
		for fact: String in review.requires:
			_expect(producers.has(fact), "observación trazable " + fact)
	for pack: Dictionary in _case.packs:
		var recognized: bool = _spatial.states.any(func(state: Dictionary) -> bool: return state.id == pack.id)
		_expect(recognized and producers.has(pack.evidence) and not _source(pack.source).is_empty(),
			"procedencia del corte " + pack.id)
	_expect(_case.packs.size() == _spatial.states.size(), "seis carpetas espaciales")
	_expect(_case.coverage.size() == _spatial.observations.library.coverage.size(), "cinco tramos de custodia")
	for coverage: Dictionary in _case.coverage:
		var matches: Array = _spatial.observations.library.coverage.filter(
			func(record: Dictionary) -> bool: return record.id == coverage.record)
		_expect(matches.size() == 1 and matches[0].from_second == coverage.from
			and matches[0].to_second == coverage.to and matches[0].points == coverage.points
			and producers.has(coverage.evidence), "cobertura concordante " + coverage.id)


func _check_routes() -> void:
	var no_puzzles: Array = ["superponer", "comparar"]
	var without: Dictionary = _reachable(no_puzzles)
	for review: Dictionary in _case.outcomes:
		_expect(_ready_for(review, without), "accesible con hipótesis libre y sin acertijos: " + review.id)
	_expect(without.size() == _reachable([]).size(), "vías instrumentales equivalentes al contraste ordinario")
	var puzzle_only: Dictionary = _reachable(["cotejar-programa", "isabel"])
	# La entrega del borrador es un dato de entrevista independiente del ejercicio comparativo.
	_expect(puzzle_only.has("marca-album") and puzzle_only.has("cambios-aviso"),
		"ambas lecturas instrumentales pueden obtenerse por sí solas")
	_expect(not puzzle_only.has("entrega-borrador"), "comparar no acredita quién recibió copia")
	var without_marina: Dictionary = _reachable(no_puzzles + ["marina"])
	_expect(without_marina.has("paso-comedor"), "alternativa al tema de Marina mediante el hallazgo")
	var custody: Dictionary = _case.outcomes[1]
	for critical: String in ["relevo-salon", "apuntes-comedor", "terraza", "hugo", "hugo-salida"]:
		_expect(not _ready_for(custody, _reachable(no_puzzles + [critical])),
			"la falta de fuente se declara expresamente: " + critical)
	_expect(_available(_actions["escena"], {"programa": true}), "se puede inspeccionar antes de preguntar")
	_expect(_available(_actions["hugo"], {"programa": true}), "se puede conocer a Hugo antes de cotejar su visita")
	_expect(_reachable(["comision"]).has("comision"), "el anexo permite descubrir la comisión sin otro testimonio")
	var before_topic: Dictionary = _reachable(["preparativos"])
	_expect(not before_topic.has("declaracion-gabriel") and not before_topic.has("respuesta-gabriel")
		and not before_topic.has("recogidas"), "temas específicos cerrados antes de los descubrimientos")
	var without_pressure: Dictionary = _reachable(no_puzzles + ["contraste-gabriel", "fuente", "promesa", "prestamo"])
	for review: Dictionary in _case.outcomes:
		_expect(_ready_for(review, without_pressure), "la reacción y los secretos opcionales no bloquean " + review.id)
	var progress: Dictionary = {"reparto": true}
	_expect(not _available(_actions["contraste-gabriel"], progress), "la reacción requiere mostrar registros")
	_discover(_actions["gabriel"], progress)
	var previous: Dictionary = progress.duplicate()
	_discover(_actions["gabriel"], progress)
	_expect(progress == previous, "repetir una declaración no duplica ni sustituye la original")
	print("Observaciones alcanzables sin acertijos: %d" % without.size())


func _overlay() -> Overlay:
	var spec: Dictionary = _case.puzzles.overlay
	var regions: Array[Dictionary] = []
	var decoys: Array[Rect2i] = []
	for region: Dictionary in spec.regions:
		var box: Array = region.bounds
		regions.append({"bounds": Rect2i(box[0], box[1], box[2], box[3]), "text": region.text})
	for box: Array in spec.decoys:
		decoys.append(Rect2i(box[0], box[1], box[2], box[3]))
	return Overlay.new(spec.id, regions, decoys, spec.rotation,
		Vector2i(spec.target[0], spec.target[1]), spec.tolerance, Vector2i(spec.start[0], spec.start[1]))


func _comparison() -> Comparison:
	var spec: Dictionary = _case.puzzles.comparison
	var left: Array[Comparison.Field] = []
	var right: Array[Comparison.Field] = []
	for field: Dictionary in spec.fields:
		left.append(Comparison.Field.new(field.id, field.label, field.left, field.left))
		right.append(Comparison.Field.new(field.id, field.label, field.right, field.right))
	return Comparison.new(spec.id, left, right)


func _check_puzzles() -> void:
	var overlay: Overlay = _overlay()
	var spec: Dictionary = _case.puzzles.overlay
	_expect(not overlay.reveal() and overlay.view().regions.is_empty(), "el texto no se revela desalineado")
	overlay.move_to(Vector2i(spec.target[0], spec.target[1]))
	_expect(overlay.reveal() and overlay.view().regions.size() == 2, "lectura de la marca y del puesto")
	_expect(not overlay.reveal(), "no se repite el abono instrumental")
	var comparison: Comparison = _comparison()
	_expect(comparison.is_valid() and comparison.view().observations.is_empty(), "comparación sin adelantar respuesta")
	comparison.toggle("renewal")
	_expect(not comparison.confirm(), "una diferencia sola es insuficiente")
	comparison.toggle("scope")
	_expect(comparison.confirm() and comparison.view().observations.size() == 2, "dos cambios objetivos del aviso")
	_expect(not comparison.confirm(), "no se duplica la confirmación")


func _show_viewer() -> void:
	root.title = "MIS-001 · expediente de pruebas"
	root.size = Vector2i(1280, 800)
	var split: HSplitContainer = HSplitContainer.new()
	root.add_child(split)
	split.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 16)
	_menu = ItemList.new()
	_menu.custom_minimum_size.x = 465
	split.add_child(_menu)
	_body = RichTextLabel.new()
	_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	split.add_child(_body)
	_menu.item_selected.connect(_open_card)
	_body.text = "Expediente de MIS-001\n\nConsulta el programa del aniversario para empezar."
	_refresh_menu()
	if "--viewer-smoke" in OS.get_cmdline_user_args():
		_expect(_menu.item_count == 1, "sólo se ve la entrada al expediente")
		_open_card(0)
		_expect(_known.has("programa") and _menu.item_count > 1, "la lectura abre temas contextuales")
		_expect(_body.text.contains("30 años del grupo"), "se presenta la pieza redactada")
		for action_id: String in ["preparativos", "relevo-salon", "terraza", "llamada", "apuntes-comedor",
				"busqueda", "hugo", "nicolas", "gabriel"]:
			_expect(_select_action(action_id), "ruta en el visor " + action_id)
		_expect(_known.has("paso-comedor"), "los apuntes de comedor son accesibles desde el hallazgo")
		_expect(not _known.has("relato-marina"), "la ruta alternativa conserva el contexto de la entrevista")
		_expect(_body.text.contains("Desde el reparto no volví a entrar"), "declaración atribuida consultable")
		_expect(_select_action("marina"), "la declaración sobre el cruce se puede consultar")
		_expect(_select_action("hugo-salida") and _known.has("entrega-original-seguida"),
			"se consulta la continuidad de persona y álbum hasta E4")
		_expect(_ready_for(_case.outcomes[1], _known), "custodia accesible en el visor sin acertijos")
		for action_id: String in ["vestibulo", "plano-mesa", "nota-a1", "comprobacion-avisador", "respuesta-e05"]:
			_expect(_select_action(action_id), "ruta de contraste E05 " + action_id)
		_expect(_known.has("aviso-interior-2047") and _known.has("cableado-e05")
			and _body.text.contains("20:47"), "respuesta en directo consultable en el visor")
		_expect(_select_action("contraste-gabriel") and _known.has("declaracion-gabriel"),
			"presentar el contraste conserva lo dicho antes")
		if _failures == 0:
			print("PASS expediente F4-T03 (%d)" % _checks)
		quit(0 if _failures == 0 else 1)


func _select_action(id: String) -> bool:
	for index: int in range(_menu.item_count):
		if _menu.get_item_metadata(index) == id:
			_open_card(index)
			return true
	return false


func _refresh_menu() -> void:
	_menu.clear()
	for action: Dictionary in _actions.values():
		if _available(action, _known):
			_menu.add_item(action.title)
			_menu.set_item_metadata(_menu.item_count - 1, action.id)


func _open_card(index: int) -> void:
	var action: Dictionary = _actions[_menu.get_item_metadata(index)]
	if action.kind == "puzzle":
		_open_puzzle(action)
		return
	_discover(action, _known)
	var source: Dictionary = _source(action.source)
	var lines: Array = [source.title, source.origin, ""]
	lines.append_array(source.lines)
	for pack: Dictionary in _case.packs:
		if pack.evidence in action.gives:
			var state: Dictionary = _spatial.states.filter(
				func(entry: Dictionary) -> bool: return entry.id == pack.id)[0]
			lines.append("")
			lines.append("%s · %s" % [state.id, state.label])
			var names: Array[String] = ["Adrián", "Beatriz", "Gabriel", "Marina", "Teresa", "Hugo", "Isabel", "Nicolás"]
			for clue: Dictionary in state.clues:
				var person: String = names[int(clue.suspect.right(1)) - 2]
				lines.append("%s · %s. %s." % [person, clue.observation, ", ".join(clue.cells)])
	_body.text = "\n".join(lines)
	_refresh_menu()


func _open_puzzle(action: Dictionary) -> void:
	var window: Window = Window.new()
	window.title = action.title
	window.size = Vector2i(1024, 660)
	var widget: Control
	var after: Callable
	if action.id == _case.puzzles.overlay.action:
		var overlay: Overlay = _overlay()
		var supports: Array[Overlay] = [overlay]
		widget = OverlayView.new(supports)
		after = func() -> bool: return overlay.view().revealed
	else:
		var comparison: Comparison = _comparison()
		widget = ComparisonView.new(comparison)
		after = func() -> bool: return comparison.view().confirmed
	window.add_child(widget)
	widget.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_child(window)
	window.close_requested.connect(func() -> void:
		if after.call():
			_discover(action, _known)
			_body.text = "Lectura instrumental registrada en el expediente."
			_refresh_menu()
		window.queue_free())
	window.popup_centered()
