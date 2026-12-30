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
	board._tiles.A1.pressed.emit()
	board._place.pressed.emit()
	board._note.text = "Entrada"
	board._save_note.pressed.emit()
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
	_expect(board._tiles.A1.text.contains("Alex") and board._note.text == "Entrada",
		"regreso al tablero con su borrador activo")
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
	invalid.boards[0].placements["FIX-A"] = "A3"
	_expect(store.save(invalid), "fixture con borrador inválido en una ranura íntegra")
	resumed = _reopen(resumed, path)
	_expect(resumed._snapshot() == partial, "rechaza estado inválido y restaura la anterior")
	resumed.queue_free()
	for slot: int in range(2):
		DirAccess.remove_absolute("%s.%d" % [path, slot])
	if _failures == 0:
		print("PASS F3-T09 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _reopen(previous: Suite, path: String) -> Suite:
	root.remove_child(previous)
	previous.queue_free()
	var suite: Suite = Suite.new(path)
	root.add_child(suite)
	suite.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	return suite


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T09 ", label)
