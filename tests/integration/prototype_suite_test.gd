extends SceneTree

const Suite = preload("res://src/bootstrap/prototype_suite.gd")
const Board = preload("res://src/presentation/screens/provisional_board.gd")
const Overlay = preload("res://src/presentation/screens/overlay_prototype.gd")
const Comparison = preload("res://src/presentation/screens/comparison_prototype.gd")
const Impression = preload("res://src/presentation/screens/impression_prototype.gd")
const Store = preload("res://src/infrastructure/storage/prototype_progress_store.gd")
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(960, 450)
	TranslationServer.set_locale("es")
	var path: String = "user://f3-integration-%d" % OS.get_process_id()
	var suite: Suite = Suite.new(path)
	root.add_child(suite)
	suite.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await process_frame
	_expect(suite._picker.item_count == 4 and suite._picker.get_item_text(0) == "Tablero", "navegación inicial en español")
	var board: Board = suite._views.board
	_pointer_click(board._tiles.A1, false)
	await process_frame
	_expect(board._cell == "A1", "selección 9×9 por ratón")
	board._place.pressed.emit()
	board._note.text = "Entrada"
	board._save_note.pressed.emit()
	_pointer_click(board._tiles.A2, true)
	await process_frame
	_expect(board._cell == "A2", "selección 9×9 por evento táctil")
	_board_9x9(board)
	var grid_scroll: ScrollContainer = board._grid.get_parent() as ScrollContainer
	grid_scroll.ensure_control_visible(board._tiles.I9)
	await process_frame
	_expect(grid_scroll.get_global_rect().has_point(board._tiles.I9.get_global_rect().get_center()),
		"el desplazamiento permite alcanzar la última casilla en 960×450")
	_pointer_click(board._tiles.I9, true)
	await process_frame
	_expect(board._cell == "I9", "selección táctil en la última casilla tras desplazar")
	grid_scroll.ensure_control_visible(board._tiles.A1)
	board._tiles.A1.pressed.emit()
	suite._picker.item_selected.emit(1)
	var overlay: Overlay = suite._views.ac01
	overlay._step(Vector2i(150, 0))
	suite._picker.item_selected.emit(2)
	var comparison: Comparison = suite._views.ac02
	comparison._fields.time[0].pressed.emit()
	suite._picker.item_selected.emit(3)
	var impression: Impression = suite._views.ac05
	impression._regions.top.pressed.emit()
	_expect(not board.visible and not overlay.visible and not comparison.visible and impression.visible,
		"solo la vista activa participa en la interacción")
	suite._picker.item_selected.emit(0)
	_expect(board._tiles.A1.tooltip_text.contains("Adrián") and board._note.text == "Entrada",
		"regreso al tablero con su borrador activo")
	board._moments.item_selected.emit(1)
	_expect(board._tiles.I9.text.begins_with("I9") and board._life.selected == 0
		and suite._models.boards[1].view().placements.is_empty(), "cada momento tiene su propia hipótesis")
	suite._picker.item_selected.emit(3)
	suite._language.item_selected.emit(1)
	var localized: Impression = suite._views.ac05
	_expect(suite._picker.get_item_text(0) == "Board" and localized._regions.top.text == "Upper area · 20/20",
		"cambiar el idioma conserva la cobertura")
	suite._save.pressed.emit()
	_expect(suite._status.text == "Progress saved" and FileAccess.file_exists(path + ".0"),
		"guardado manual desde la interfaz")
	var partial: Dictionary = suite._snapshot()

	var resumed: Suite = _reopen(suite, path)
	_expect(resumed._snapshot() == partial and resumed._active == "ac05", "reinicio conserva las cuatro sesiones y la vista")
	_expect(resumed._models.boards[0].progress().notes == {"A1": "Entrada"}
		and resumed._models.overlays[0].progress().offset == Vector2i(-750, 900)
		and resumed._models.comparison.progress().selected == ["time"]
		and resumed._models.impression.progress().covered.size() == 20,
		"restauración de borrador, desplazamiento, selección y cobertura")
	resumed._picker.item_selected.emit(0)
	board = resumed._views.board
	_expect(board._moment == 1 and board._life.get_item_text(1) == "Victim · alive (hypothesis)",
		"el momento seleccionado persiste tras volver en inglés")
	board._moments.item_selected.emit(0)
	_expect(board._tiles.I9.text.contains("V") and board._life.selected == 1
		and board._status.text == "Hypothesis complete", "ubicación, vida y completitud restauradas")
	board._moments.item_selected.emit(1)
	resumed._picker.item_selected.emit(3)
	localized = resumed._views.ac05
	localized._regions.bottom.pressed.emit()
	resumed.notification(NOTIFICATION_APPLICATION_PAUSED)
	_expect(FileAccess.file_exists(path + ".1") and localized._result.text.contains("07:40"),
		"la suspensión guarda el resultado en la otra ranura")
	var finished: Dictionary = resumed._snapshot()
	resumed = _reopen(resumed, path)
	_expect(resumed._snapshot() == finished and not resumed._models.impression.shade_region("bottom"),
		"reinicio sin duplicar resultado instrumental")

	var broken: FileAccess = FileAccess.open(path + ".1", FileAccess.WRITE)
	broken.store_buffer(PackedByteArray([0, 1, 2]))
	broken.close()
	resumed = _reopen(resumed, path)
	_expect(resumed._snapshot() == partial, "recupera la ranura anterior tras escritura incompleta")
	var store: Store = Store.new(path)
	store.accept(store.candidates()[0])
	var invalid: Dictionary = partial.duplicate(true)
	invalid.boards[0].victim_hypothesis.location_cell_id = "A1"
	_expect(store.save(invalid), "fixture con borrador inválido en una ranura íntegra")
	resumed = _reopen(resumed, path)
	_expect(resumed._snapshot() == partial, "rechaza estado inválido y restaura la anterior")
	_legacy_progress(path, partial)
	_future_progress(path + "-future", partial)
	resumed.queue_free()
	for slot: int in range(2):
		DirAccess.remove_absolute("%s.%d" % [path, slot])
	if _failures == 0:
		print("PASS F3-T09 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _pointer_click(control: Control, touch: bool) -> void:
	var position: Vector2 = control.get_global_rect().get_center()
	for pressed: bool in [true, false]:
		if touch:
			var event: InputEventScreenTouch = InputEventScreenTouch.new()
			event.position = position
			event.pressed = pressed
			Input.parse_input_event(event)
		else:
			var event: InputEventMouseButton = InputEventMouseButton.new()
			event.position = position
			event.global_position = position
			event.button_index = MOUSE_BUTTON_LEFT
			event.pressed = pressed
			Input.parse_input_event(event)
		Input.flush_buffered_events()


func _board_9x9(board: Board) -> void:
	_expect(FileAccess.get_sha256(Suite.BOARD_PATH) == FileAccess.get_sha256(
		"res://tests/fixtures/mis001_candidate_9x9.json"), "copia jugable idéntica al candidato aprobado")
	_expect(board._tiles.size() == 81 and board._suspects.item_count == 9
		and board._tiles.A3.get_child_count() > 0 and board._tiles.E5.tooltip_text.contains("Salón"),
		"81 casillas, límites visibles, zona y nueve fichas seleccionables")
	var positions: Array[String] = ["A1", "B4", "C8", "D2", "E6", "F7", "G3", "H5"]
	for index: int in range(1, positions.size()):
		board._suspects.select(index)
		board._tiles[positions[index]].pressed.emit()
		board._place.pressed.emit()
	_expect(board._status.text == "Hipótesis completa", "las ocho fichas completan el tablero")
	board._suspects.select(8)
	board._tiles.A2.pressed.emit()
	board._place.pressed.emit()
	_expect(board._status.text.contains("Ya hay una ficha en esa fila")
		and board._drafts[0].view().victim_hypothesis.is_empty(), "conflicto público de víctima")
	board._tiles.I9.pressed.emit()
	board._place.pressed.emit()
	board._life.item_selected.emit(1)
	_expect(board._tiles.I9.text.contains("V") and board._life.selected == 1
		and board._status.text == "Hipótesis completa", "la ficha opcional y vida hipotética se muestran")
	board._remove.pressed.emit()
	_expect(not board._tiles.I9.text.contains("V") and board._life.selected == 1
		and board._status.text == "Hipótesis completa", "retirar la víctima conserva vida y completitud")
	board._undo.pressed.emit()
	_expect(board._tiles.I9.text.contains("V"), "deshacer retirada")
	board._redo.pressed.emit()
	_expect(not board._tiles.I9.text.contains("V"), "rehacer retirada")
	board._undo.pressed.emit()
	board._tiles.A1.pressed.emit()


func _legacy_progress(path: String, snapshot: Dictionary) -> void:
	var old_path: String = path + "-legacy"
	var new_path: String = path + "-migrated"
	var legacy: Dictionary = snapshot.duplicate(true)
	legacy.erase("board_moment")
	legacy.boards = [
		{"state_id": "DEMO-0", "placements": {"FIX-A": "A1"}, "notes": {"A1": "Legado"}},
		{"state_id": "DEMO-1", "placements": {}, "notes": {}},
	]
	_expect(Store.new(old_path).save(legacy), "instantánea de la muestra 3×3")
	var migrated: Suite = Suite.new(new_path, "", old_path)
	root.add_child(migrated)
	_expect(migrated._models.boards[0].view().width == 9
		and migrated._models.boards[0].progress().notes.is_empty()
		and migrated._models.impression.progress() == snapshot.impression,
		"importación del progreso compatible al perfil 9×9")
	migrated._save.pressed.emit()
	_expect(Store.new(old_path).candidates()[0].state == legacy and FileAccess.file_exists(new_path + ".0"),
		"el guardado 3×3 permanece intacto y el nuevo usa otro perfil")
	migrated.queue_free()
	DirAccess.remove_absolute(old_path + ".0")
	DirAccess.remove_absolute(new_path + ".0")


func _reopen(previous: Suite, path: String) -> Suite:
	root.remove_child(previous)
	previous.queue_free()
	var suite: Suite = Suite.new(path)
	root.add_child(suite)
	suite.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	return suite


func _future_progress(path: String, snapshot: Dictionary) -> void:
	var payload: PackedByteArray = var_to_bytes({"version": 2, "revision": 3, "state": snapshot})
	var context: HashingContext = HashingContext.new()
	context.start(HashingContext.HASH_SHA256)
	context.update(payload)
	var future: PackedByteArray = context.finish() + payload
	var fixture: FileAccess = FileAccess.open(path + ".0", FileAccess.WRITE)
	fixture.store_buffer(future)
	fixture.close()

	var suite: Suite = Suite.new(path)
	root.add_child(suite)
	_expect(suite._snapshot() != snapshot, "no carga la instantánea de versión futura")
	suite._save.pressed.emit()
	_expect(suite._save_status == "F3_SAVE_FAILED" and FileAccess.get_file_as_bytes(path + ".0") == future,
		"el guardado manual rechaza la escritura sobre la única ranura futura")
	suite.queue_free()
	DirAccess.remove_absolute(path + ".0")

	_expect(Store.new(path).save(snapshot), "crea una ranura v1 junto a la futura")
	fixture = FileAccess.open(path + ".1", FileAccess.WRITE)
	fixture.store_buffer(future)
	fixture.close()
	var current: PackedByteArray = FileAccess.get_file_as_bytes(path + ".0")
	var mixed: Suite = Suite.new(path)
	root.add_child(mixed)
	_expect(mixed._snapshot() == snapshot, "restaura v1 aunque la otra ranura sea futura")
	mixed._language.item_selected.emit(0)
	mixed.notification(NOTIFICATION_APPLICATION_PAUSED)
	_expect(mixed._save_status == "F3_SAVE_FAILED" and mixed._snapshot() != snapshot,
		"la suspensión rechaza la escritura y conserva los cambios en memoria")
	_expect(FileAccess.get_file_as_bytes(path + ".0") == current
		and FileAccess.get_file_as_bytes(path + ".1") == future,
		"el guardado conserva la ranura futura y la última ranura v1")
	mixed.queue_free()
	DirAccess.remove_absolute(path + ".0")
	DirAccess.remove_absolute(path + ".1")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T09 ", label)
