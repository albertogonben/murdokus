extends SceneTree

const Session = preload("res://src/domain/puzzles/impression_session.gd")
const Demo = preload("res://src/bootstrap/impression_demo.gd")
const Screen = preload("res://src/presentation/screens/impression_prototype.gd")
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var english: Session = _coverage(false)
	var spanish: Session = _coverage(true)
	_expect(english.view().impression.id == spanish.view().impression.id, "ID instrumental estable por idioma")
	_contracts()
	await _controls()
	if _failures == 0:
		print("PASS F3-T08 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _coverage(spanish: bool) -> Session:
	var session: Session = Demo.create(spanish)
	_expect(session.is_valid(), "fixture válido")
	_expect(session.view().covered.is_empty() and session.view().impression.is_empty()
		and not str(session.view()).contains("07:40"), "sin trazas privadas en la proyección inicial")
	_expect(not session.shade_stroke(Vector2i(-1, 0), Vector2i.ZERO)
		and not session.shade_region("missing") and session.progress().covered.is_empty(), "acción fuera de región")
	_expect(not session.shade_region("middle") and session.progress().covered.size() == 20,
		"zona sin impresión no revela")
	session.shade_stroke(Vector2i(0, 0), Vector2i(9, 0))
	session.shade_stroke(Vector2i(9, 0), Vector2i(0, 0))
	_expect(session.view().regions[0].covered == 10, "el tramo continuo cubre diez celdas únicas")
	session.shade_stroke(Vector2i(0, 1), Vector2i(7, 1))
	session.shade_stroke(Vector2i(0, 4), Vector2i(9, 4))
	session.shade_stroke(Vector2i(0, 5), Vector2i(5, 5))
	_expect(session.progress().covered.size() == 54 and session.view().impression.is_empty(),
		"90 % global y 80 % en una zona requerida siguen sin revelar ninguna lectura")
	var saved: Dictionary = session.progress()
	var resumed: Session = Demo.create(spanish)
	_expect(resumed.restore(saved) and resumed.progress() == saved and resumed.view().impression.is_empty(),
		"restauración parcial sin adelantar la revelación")
	_expect(resumed.shade_stroke(Vector2i(6, 5), Vector2i(6, 5)), "revela exactamente al alcanzar 17 de 20")
	var readings: Dictionary = resumed.view().impression.readings
	var top: String = "Recogida en el patio interior" if spanish else "Pickup in the inner courtyard"
	_expect(readings == {"top": top, "bottom": "07:40"}, "solo las impresiones previstas en el idioma elegido")
	var resolved: Dictionary = resumed.progress()
	_expect(not resumed.shade_region("bottom") and resumed.progress() == resolved
		and not resumed.restore(saved), "resultado único y sin reapertura de sesión revelada")
	_expect(session.restore(resolved) and session.view().impression == resumed.view().impression
		and not session.shade_region("top"), "restaurar resultado conserva la lectura sin emitirla otra vez")
	readings.clear()
	_expect(not resumed.view().impression.readings.is_empty(), "copia aislada de la lectura")
	return resumed


func _contracts() -> void:
	var area: Rect2i = Rect2i(0, 0, 3, 3)
	var region: Session.Region = Session.Region.new("area", area, "First")
	var alternative: Session.Region = Session.Region.new("area", area, "Second")
	var a: Session = Session.new("demopad", "result-1", area.size, [region], 100)
	var b: Session = Session.new("demopad", "result-2", area.size, [alternative], 100)
	a.shade_stroke(Vector2i.ZERO, Vector2i(2, 2))
	b.shade_stroke(Vector2i.ZERO, Vector2i(2, 2))
	_expect(a.progress().covered == [Vector2i.ZERO, Vector2i(1, 1), Vector2i(2, 2)],
		"pasada diagonal en coordenadas discretas")
	_expect(a.view() == b.view(), "diferentes impresiones producen la misma proyección antes de revelar")
	_expect(a.shade_region("area") and a.view().impression.readings.area == "First",
		"la selección accesible usa el mismo umbral de cobertura")
	_expect(not Session.new("invalid", "result", area.size, [region, alternative], 100).is_valid(),
		"zona duplicada")
	_expect(not Session.new("invalid", "result", area.size,
		[region, Session.Region.new("other", Rect2i(2, 2, 1, 1))], 100).is_valid(), "zonas superpuestas")
	_expect(not Session.new("invalid", "result", Vector2i.ONE, [region], 100).is_valid(), "zona fuera del papel")
	_expect(not Session.new("invalid", "result", area.size, [region], 101).is_valid(), "umbral inválido")
	var before: Dictionary = b.progress()
	for invalid: Dictionary in [
		{"artifact": "other", "covered": []},
		{"artifact": "demopad", "covered": [Vector2i(3, 0)]},
		{"artifact": "demopad", "covered": [Vector2i.ZERO, Vector2i.ZERO]},
		{"artifact": "demopad", "covered": ["1,1"]},
	]:
		_expect(not b.restore(invalid) and b.progress() == before, "restauración inválida sin mutación")


func _controls() -> void:
	TranslationServer.set_locale("en")
	root.size = Vector2i(640, 360)
	var session: Session = Demo.create(false)
	var screen: Screen = Screen.new(session)
	screen.size = Vector2(640, 360)
	root.add_child(screen)
	await process_frame
	var paper: Rect2 = screen._surface._paper()
	var unit: Vector2 = paper.size / Vector2(10, 6)
	var surface_to_viewport: Transform2D = screen._surface.get_global_transform_with_canvas()
	var mouse: InputEventMouseButton = InputEventMouseButton.new()
	mouse.button_index = MOUSE_BUTTON_LEFT
	mouse.pressed = true
	mouse.position = surface_to_viewport * (paper.position + unit * Vector2(0.5, 0.5))
	root.push_input(mouse, true)
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()
	motion.button_mask = MOUSE_BUTTON_MASK_LEFT
	motion.position = surface_to_viewport * (paper.position + unit * Vector2(9.5, 0.5))
	root.push_input(motion, true)
	mouse.pressed = false
	root.push_input(mouse, true)
	_expect(session.view().regions[0].covered == 10 and screen._result.text.is_empty()
		and not screen._result.visible, "arrastre de ratón y lectura ausente de la etiqueta")

	var partial: Dictionary = session.progress()
	screen._pause.pressed.emit()
	_expect(not screen._work.visible and screen._pause.text == "Resume", "pausa accesible")
	screen._pause.pressed.emit()
	_expect(screen._work.visible and session.progress() == partial, "reanuda la cobertura anterior")
	var touch: InputEventScreenTouch = InputEventScreenTouch.new()
	touch.index = 4
	touch.pressed = true
	touch.position = surface_to_viewport * (paper.position + unit * Vector2(0.5, 4.5))
	root.push_input(touch, true)
	var drag: InputEventScreenDrag = InputEventScreenDrag.new()
	drag.index = 3
	drag.position = surface_to_viewport * (paper.position + unit * Vector2(9.5, 4.5))
	root.push_input(drag, true)
	_expect(session.view().regions[2].covered == 1, "ignora un dedo secundario")
	drag.index = 4
	root.push_input(drag, true)
	touch.pressed = false
	root.push_input(touch, true)
	_expect(session.view().regions[2].covered == 10, "arrastre táctil continuo")
	var top: Button = screen._regions.top
	_expect(top.get_rect().size.y >= 48 and top.text == "Upper area · 10/20", "botón de zona con cobertura legible")
	top.grab_focus()
	var accept: InputEventKey = InputEventKey.new()
	accept.keycode = KEY_ENTER
	accept.pressed = true
	root.push_input(accept)
	accept.pressed = false
	root.push_input(accept)
	_expect(screen._result.text.is_empty() and top.disabled, "cubrir la primera zona no adelanta el resultado")
	await process_frame
	var bottom: Button = screen._regions.bottom
	mouse.position = bottom.get_global_transform_with_canvas() * (bottom.size * 0.5)
	var hover: InputEventMouseMotion = InputEventMouseMotion.new()
	hover.position = mouse.position
	root.push_input(hover, true)
	mouse.pressed = true
	root.push_input(mouse, true)
	mouse.pressed = false
	root.push_input(mouse, true)
	_expect(screen._result.visible and screen._result.text == "Pickup in the inner courtyard · 07:40"
		and screen._regions.middle.disabled, "resultado accesible con los mismos datos que el papel")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T08 ", label)
