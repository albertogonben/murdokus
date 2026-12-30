extends SceneTree

const Session = preload("res://src/domain/puzzles/comparison_session.gd")
const Demo = preload("res://src/bootstrap/comparison_demo.gd")
const Screen = preload("res://src/presentation/screens/comparison_prototype.gd")
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	for spanish: bool in [true, false]:
		_documented_changes(spanish)
	_invalid_versions()
	await _controls()
	if _failures == 0:
		print("PASS F3-T07 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _documented_changes(spanish: bool) -> void:
	var puzzle: Session = Demo.create(spanish)
	_expect(puzzle.is_valid(), "versiones compatibles")
	var initial: Dictionary = puzzle.view()
	_expect(initial.left[0].id == "reference" and initial.right[0].id == "packages",
		"orden independiente de cada versión")
	initial.left[1].display = "mutación"
	_expect(initial.observations.is_empty() and not initial.right[1].has("value")
		and puzzle.view().left[1].display == "18:30", "proyección aislada y sin respuesta")
	puzzle.toggle("unknown")
	puzzle.toggle("reference")
	_expect(not puzzle.confirm() and puzzle.view().observations.is_empty(), "reordenar no cambia el contenido")
	puzzle.toggle("reference")
	puzzle.toggle("time")
	var partial: Dictionary = puzzle.progress()
	var resumed: Session = Demo.create(spanish)
	_expect(resumed.restore(partial) and resumed.progress() == partial, "restauración parcial")
	_expect(not resumed.confirm() and resumed.view().observations.is_empty(), "selección incompleta")
	resumed.toggle("place")
	resumed.toggle("packages")
	_expect(not resumed.confirm() and resumed.view().observations.is_empty(), "04 y 4 son el mismo valor")
	resumed.toggle("packages")
	_expect(resumed.confirm(), "conjunto exacto de diferencias")
	var observations: Array = resumed.view().observations
	var location: String = "Recepción del almacén cubierto" if spanish else "Reception at the covered warehouse"
	_expect(observations.size() == 2 and observations[0].id == "time"
		and observations[0].before == "18:30" and observations[0].after == "19:15"
		and observations[1].id == "place" and observations[1].after == location, "observaciones objetivas localizadas")
	var finished: Dictionary = resumed.progress()
	resumed.toggle("time")
	_expect(not resumed.confirm() and resumed.progress() == finished, "confirmación idempotente")
	_expect(puzzle.restore(finished) and puzzle.view().observations == observations, "restauración confirmada")
	for invalid: Dictionary in [
		{"comparison": finished.comparison, "selected": ["time"], "confirmed": true},
		{"comparison": finished.comparison, "selected": ["time", "time"], "confirmed": false},
		{"comparison": "other", "selected": [], "confirmed": false},
	]:
		_expect(not puzzle.restore(invalid) and puzzle.progress() == finished, "restauración inválida sin mutación")


func _invalid_versions() -> void:
	var a: Session.Field = Session.Field.new("a", "A", "1", "01")
	var same: Session.Field = Session.Field.new("a", "A", "1", "1")
	var invisible: Session.Field = Session.Field.new("a", "A", "2", "01")
	var extra: Session.Field = Session.Field.new("b", "B", "3", "3")
	_expect(not Session.new("duplicate", [a], [same, same]).is_valid(), "ID duplicado")
	_expect(not Session.new("missing", [a], [extra]).is_valid(), "ID sin contraparte")
	_expect(not Session.new("format", [a], [same]).is_valid(), "sin cambios semánticos")
	_expect(not Session.new("invisible", [a], [invisible]).is_valid(), "cambio sin representación visible")


func _controls() -> void:
	TranslationServer.set_locale("en")
	var puzzle: Session = Demo.create(false)
	var screen: Screen = Screen.new(puzzle)
	screen.size = Vector2(640, 360)
	root.add_child(screen)
	await process_frame
	var before: Button = screen._fields.place[0]
	var after: Button = screen._fields.place[1]
	var normal: int = before.get_theme_font_size("font_size")
	_expect(screen._zoom_out.disabled and before.get_rect().size.y >= 48, "zoom inicial y área de toque")
	for step: int in range(3):
		screen._zoom_in.pressed.emit()
	await process_frame
	_expect(screen._zoom_label.text == "175%" and screen._zoom_in.disabled
		and normal < before.get_theme_font_size("font_size")
		and before.get_theme_font_size("font_size") == after.get_theme_font_size("font_size"),
		"zoom de ambas versiones y límite superior")
	screen._zoom_out.pressed.emit()
	_expect(screen._zoom_label.text == "150%" and not screen._zoom_in.disabled, "reducir zoom")
	after.pressed.emit()
	_expect(before.button_pressed and after.button_pressed, "selección sincronizada por ID")
	screen._check.pressed.emit()
	_expect(screen._status.text == "Review your selection in both records." and not screen._result.visible,
		"revisión genérica sin señalar la respuesta")
	screen._fields.time[0].pressed.emit()
	screen._check.pressed.emit()
	_expect(screen._result.visible and screen._result.text.contains("18:30 → 19:15")
		and screen._check.disabled and after.disabled, "confirmación instrumental desde la vista")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T07 ", label)
