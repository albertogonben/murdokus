extends MarginContainer

const Session = preload("res://src/domain/puzzles/comparison_session.gd")
const ZOOM: Array[int] = [100, 125, 150, 175]

var _session: Session
var _zoom: int = 0
var _fields: Dictionary[String, Array] = {}
var _zoom_out: Button
var _zoom_in: Button
var _zoom_label: Label
var _check: Button
var _status: Label
var _result: Label


func _init(session: Session) -> void:
	_session = session


func _ready() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 12)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	var bar: HBoxContainer = HBoxContainer.new()
	layout.add_child(bar)
	_zoom_out = _button(bar, "CMP_SMALLER", _change_zoom.bind(-1))
	_zoom_in = _button(bar, "CMP_LARGER", _change_zoom.bind(1))
	_zoom_label = Label.new()
	bar.add_child(_zoom_label)
	_check = _button(bar, "CMP_CHECK", _confirm)
	var versions: HBoxContainer = HBoxContainer.new()
	versions.size_flags_vertical = Control.SIZE_EXPAND_FILL
	versions.add_theme_constant_override("separation", 16)
	layout.add_child(versions)
	var view: Dictionary = _session.view()
	_document(versions, "CMP_FIRST", view.left)
	_document(versions, "CMP_SECOND", view.right)
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_status)
	_result = Label.new()
	_result.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_result)
	_change_zoom(0)
	_refresh()


func _document(parent: HBoxContainer, title: String, fields: Array) -> void:
	var panel: VBoxContainer = VBoxContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(panel)
	var heading: Label = Label.new()
	heading.text = tr(title)
	heading.add_theme_font_size_override("font_size", 22)
	panel.add_child(heading)
	var scroll: ScrollContainer = ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.follow_focus = true
	panel.add_child(scroll)
	var rows: VBoxContainer = VBoxContainer.new()
	rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rows.add_theme_constant_override("separation", 6)
	scroll.add_child(rows)
	for field: Dictionary in fields:
		var row: Button = Button.new()
		row.text = "%s\n%s" % [field.label, field.display]
		row.alignment = HORIZONTAL_ALIGNMENT_LEFT
		row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		row.toggle_mode = true
		row.pressed.connect(_toggle.bind(field.id))
		rows.add_child(row)
		if not _fields.has(field.id):
			_fields[field.id] = []
		_fields[field.id].append(row)


func _change_zoom(delta: int) -> void:
	_zoom = clampi(_zoom + delta, 0, ZOOM.size() - 1)
	var scale_percent: int = ZOOM[_zoom]
	for paired: Array in _fields.values():
		for row: Button in paired:
			row.add_theme_font_size_override("font_size", roundi(17 * scale_percent / 100.0))
			row.custom_minimum_size.y = roundi(64 * scale_percent / 100.0)
	_zoom_label.text = "%d%%" % scale_percent
	_zoom_out.disabled = _zoom == 0
	_zoom_in.disabled = _zoom == ZOOM.size() - 1


func _toggle(field_id: String) -> void:
	_session.toggle(field_id)
	_refresh()


func _confirm() -> void:
	_refresh(not _session.confirm())


func _refresh(rejected: bool = false) -> void:
	var view: Dictionary = _session.view()
	for id: String in _fields:
		for row: Button in _fields[id]:
			row.set_pressed_no_signal(view.selected.has(id))
			row.disabled = view.confirmed
	_check.disabled = view.confirmed
	_status.text = tr("CMP_PICK")
	if view.confirmed:
		_status.text = tr("CMP_OBSERVED")
	elif rejected:
		_status.text = tr("CMP_REVIEW")
	var lines: PackedStringArray = []
	for observation: Dictionary in view.observations:
		lines.append("%s — %s → %s" % [observation.label, observation.before, observation.after])
	_result.text = "\n".join(lines)
	_result.visible = view.confirmed


func _button(parent: Control, key: String, action: Callable) -> Button:
	var button: Button = Button.new()
	button.text = tr(key)
	button.custom_minimum_size = Vector2(48, 48)
	button.pressed.connect(action)
	parent.add_child(button)
	return button
