extends SceneTree

const Session = preload("res://src/domain/puzzles/overlay_session.gd")
const Demo = preload("res://src/bootstrap/overlay_demo.gd")
const Screen = preload("res://src/presentation/screens/overlay_prototype.gd")
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	for spanish: bool in [true, false]:
		var supports: Array[Session] = Demo.supports(spanish)
		_solve(supports[0], Vector2i(600, -300), 0, "Entrada de servicio" if spanish else "Service entrance")
		_solve(supports[1], Vector2i(-600, 300), 180, "Caja azul" if spanish else "Blue container")
	var regions: Array[Dictionary] = [{"bounds": Rect2i(2500, 2500, 1000, 800), "text": "test"}]
	var distractor: Session = Session.new("decoy", regions, [Rect2i(3650, 2550, 200, 200)],
		0, Vector2i.ZERO, 150, Vector2i.ZERO)
	distractor.move_to(Vector2i(150, 0))
	_expect(not distractor.reveal(), "un desplazamiento tolerado no puede mostrar un distractor")
	distractor.move_to(Vector2i.ZERO)
	_expect(distractor.reveal(), "contacto de bordes sin intersección")
	_pointer()
	if _failures == 0:
		print("PASS F3-T06 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _solve(session: Session, target: Vector2i, angle: int, expected: String) -> void:
	_expect(session.view().regions.is_empty() and not str(session.view()).contains(expected),
		"proyección inicial sin lectura")
	_expect(not session.reveal(), "transformación inicial rechazada")
	session.move_to(target + Vector2i(70, 40))
	var partial: Dictionary = session.progress()
	session.move_to(Vector2i.ZERO)
	_expect(session.restore(partial) and session.progress() == partial, "restauración parcial")
	var malformed: Dictionary = partial.duplicate()
	malformed.revealed = true
	malformed.offset = target + Vector2i(151, 0)
	_expect(not session.restore(malformed) and session.progress() == partial, "lectura inválida al restaurar")
	if angle == 0:
		session.rotate()
	session.move_to(target)
	_expect(not session.reveal() and session.view().regions.is_empty(), "orientación incorrecta")
	session.rotate()
	session.move_to(target + Vector2i(151, 0))
	_expect(not session.reveal(), "fuera de tolerancia por una unidad")
	session.move_to(target + Vector2i(150, -150))
	_expect(session.reveal() and session.view().regions[0].text == expected, "límite incluido y lectura localizada")
	var solved: Dictionary = session.progress()
	session.rotate()
	session.move_to(Vector2i.ZERO)
	_expect(not session.reveal() and session.progress() == solved, "resultado idempotente")
	_expect(session.restore(solved) and session.view().regions.size() == 2, "restauración con lectura válida")


func _pointer() -> void:
	var supports: Array[Session] = Demo.supports(false)
	var screen: Screen = Screen.new(supports)
	root.add_child(screen)
	var mouse: InputEventMouseButton = InputEventMouseButton.new()
	mouse.button_index = MOUSE_BUTTON_LEFT
	mouse.pressed = true
	mouse.position = Vector2(30, 30)
	screen._surface._gui_input(mouse)
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()
	motion.position = mouse.position + screen._surface._paper().size * Vector2(0.15, -0.12)
	screen._surface._gui_input(motion)
	mouse.pressed = false
	screen._surface._gui_input(mouse)
	_expect(supports[0].progress().offset == Vector2i(600, -300), "arrastre de ratón normalizado")
	_expect(screen._result.text.is_empty(), "alinear no expone texto antes de confirmar")
	screen._reveal()
	_expect(screen._result.text == "Service entrance · 18:30", "lectura visible tras confirmar")
	screen.select_support(1)
	var touch: InputEventScreenTouch = InputEventScreenTouch.new()
	touch.index = 4
	touch.pressed = true
	touch.position = Vector2(20, 20)
	screen._surface._gui_input(touch)
	var drag: InputEventScreenDrag = InputEventScreenDrag.new()
	drag.index = 3
	drag.position = touch.position + screen._surface._paper().size * Vector2(-0.15, 0.12)
	screen._surface._gui_input(drag)
	_expect(supports[1].progress().offset == Vector2i(900, -900), "ignorar otro dedo")
	drag.index = 4
	screen._surface._gui_input(drag)
	touch.pressed = false
	screen._surface._gui_input(touch)
	_expect(supports[1].progress().offset == Vector2i(-600, 300), "arrastre táctil normalizado")
	screen._step(Vector2i(150, 0))
	screen._rotate()
	screen._reveal()
	_expect(screen._result.text == "Blue container · B-14", "alternativa por pasos y giro")
	screen.select_support(0)
	_expect(screen._result.text == "Service entrance · 18:30", "retorno a la lectura anterior")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T06 ", label)
