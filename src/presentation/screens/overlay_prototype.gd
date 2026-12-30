extends MarginContainer

const Session = preload("res://src/domain/puzzles/overlay_session.gd")
const Surface = preload("res://src/presentation/components/overlay_surface.gd")
const STEP: int = 150

var _supports: Array[Session] = []
var _index: int = 0
var _surface: Surface
var _status: Label
var _result: Label
var _pick: OptionButton


func _init(supports: Array[Session]) -> void:
	_supports.assign(supports)


func _ready() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 12)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	_pick = OptionButton.new()
	_pick.custom_minimum_size.y = 48
	_pick.add_item(tr("AC_NOTE"))
	_pick.add_item(tr("AC_INVENTORY"))
	_pick.item_selected.connect(select_support)
	layout.add_child(_pick)
	var body: HBoxContainer = HBoxContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(body)
	_surface = Surface.new()
	_surface.clip_contents = true
	_surface.custom_minimum_size = Vector2(180, 160)
	_surface.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_surface.moved.connect(_move)
	body.add_child(_surface)
	var controls: VBoxContainer = VBoxContainer.new()
	body.add_child(controls)
	var directions: GridContainer = GridContainer.new()
	directions.columns = 2
	controls.add_child(directions)
	_button(directions, "AC_LEFT", _step.bind(Vector2i(-STEP, 0)))
	_button(directions, "AC_RIGHT", _step.bind(Vector2i(STEP, 0)))
	_button(directions, "AC_UP", _step.bind(Vector2i(0, -STEP)))
	_button(directions, "AC_DOWN", _step.bind(Vector2i(0, STEP)))
	_button(controls, "AC_ROTATE", _rotate)
	_button(controls, "AC_REVEAL", _reveal)
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_status)
	_result = Label.new()
	_result.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_result)
	_refresh()


func select_support(index: int) -> void:
	_index = index
	_pick.select(index)
	_surface.cancel_drag()
	_refresh()


func _step(delta: Vector2i) -> void:
	_move(_supports[_index].progress().offset + delta)


func _move(offset: Vector2i) -> void:
	_supports[_index].move_to(offset)
	_refresh()


func _rotate() -> void:
	_supports[_index].rotate()
	_refresh()


func _reveal() -> void:
	_supports[_index].reveal()
	_refresh(not _supports[_index].progress().revealed)


func _refresh(rejected: bool = false) -> void:
	var data: Dictionary = _supports[_index].view()
	_surface.show_model(data)
	_status.text = tr("AC_ALIGN")
	if data.revealed:
		_status.text = tr("AC_REVEALED")
	elif rejected:
		_status.text = tr("AC_TRY_AGAIN")
	var lines: PackedStringArray = []
	for region: Dictionary in data.regions:
		lines.append(region.text)
	_result.text = " · ".join(lines)
	_result.visible = data.revealed


func _button(parent: Control, key: String, action: Callable) -> void:
	var button: Button = Button.new()
	button.text = tr(key)
	button.custom_minimum_size = Vector2(48, 48)
	button.pressed.connect(action)
	parent.add_child(button)
