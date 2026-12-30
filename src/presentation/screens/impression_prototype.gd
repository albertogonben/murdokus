extends MarginContainer

const Session = preload("res://src/domain/puzzles/impression_session.gd")
const Surface = preload("res://src/presentation/components/impression_surface.gd")
const REGION_LABELS: Dictionary = {
	"top": "IMP_TOP", "middle": "IMP_MIDDLE", "bottom": "IMP_BOTTOM",
}

var _session: Session
var _surface: Surface
var _work: VBoxContainer
var _pause: Button
var _status: Label
var _result: Label
var _regions: Dictionary[String, Button] = {}


func _init(session: Session) -> void:
	_session = session


func _ready() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 12)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	var top: HBoxContainer = HBoxContainer.new()
	layout.add_child(top)
	var title: Label = Label.new()
	title.text = tr("IMP_TITLE")
	title.add_theme_font_size_override("font_size", 22)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(title)
	_pause = _button(top, _toggle_pause)
	_pause.text = tr("IMP_PAUSE")
	_work = VBoxContainer.new()
	_work.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(_work)
	var body: HBoxContainer = HBoxContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_work.add_child(body)
	_surface = Surface.new()
	_surface.clip_contents = true
	_surface.custom_minimum_size = Vector2(160, 130)
	_surface.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_surface.shaded.connect(_stroke)
	body.add_child(_surface)
	var controls: VBoxContainer = VBoxContainer.new()
	body.add_child(controls)
	for region: Dictionary in _session.view().regions:
		_regions[region.id] = _button(controls, _shade_region.bind(region.id))
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_work.add_child(_status)
	_result = Label.new()
	_result.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_work.add_child(_result)
	_refresh()


func _toggle_pause() -> void:
	_surface.cancel_drag()
	_work.visible = not _work.visible
	_pause.text = tr("IMP_PAUSE" if _work.visible else "IMP_RESUME")


func _stroke(first: Vector2i, last: Vector2i) -> void:
	_session.shade_stroke(first, last)
	_refresh()


func _shade_region(id: String) -> void:
	_session.shade_region(id)
	_refresh()


func _refresh() -> void:
	var view: Dictionary = _session.view()
	var revealed: bool = not view.impression.is_empty()
	_surface.show_model(view)
	var readings: PackedStringArray = []
	for region: Dictionary in view.regions:
		var bounds: Rect2i = region.bounds
		var capacity: int = bounds.get_area()
		var button: Button = _regions[region.id]
		button.text = tr("IMP_AREA") % [tr(REGION_LABELS.get(region.id, region.id)), region.covered, capacity]
		button.disabled = revealed or region.covered == capacity
		if revealed and view.impression.readings.has(region.id):
			readings.append(view.impression.readings[region.id])
	_status.text = tr("IMP_REVEALED" if revealed else "IMP_INSTRUCTIONS")
	_result.text = " · ".join(readings)
	_result.visible = revealed


func _button(parent: Control, action: Callable) -> Button:
	var button: Button = Button.new()
	button.custom_minimum_size = Vector2(48, 48)
	button.pressed.connect(action)
	parent.add_child(button)
	return button
