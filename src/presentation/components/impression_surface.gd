extends Control

signal shaded(first: Vector2i, last: Vector2i)

const OUTSIDE: Vector2i = Vector2i(-1, -1)
var _model: Dictionary = {}
var _mouse_drag: bool = false
var _finger: int = -1
var _previous: Vector2i = OUTSIDE


func show_model(data: Dictionary) -> void:
	_model = data
	queue_redraw()


func cancel_drag() -> void:
	_mouse_drag = false
	_finger = -1
	_previous = OUTSIDE


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		cancel_drag()
	elif what == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree():
		cancel_drag()


func _gui_input(event: InputEvent) -> void:
	if _model.is_empty() or not _model.impression.is_empty():
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.device == InputEvent.DEVICE_ID_EMULATION or _finger >= 0:
			return
		_mouse_drag = event.pressed
		_previous = OUTSIDE
		if _mouse_drag:
			_shade(event.position)
		accept_event()
	elif event is InputEventMouseMotion and _mouse_drag:
		if not (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
			cancel_drag()
			return
		_shade(event.position)
		accept_event()
	elif event is InputEventScreenTouch:
		if event.pressed and _finger < 0 and not _mouse_drag:
			_finger = event.index
			_previous = OUTSIDE
			_shade(event.position)
			accept_event()
		elif not event.pressed and event.index == _finger:
			cancel_drag()
			accept_event()
	elif event is InputEventScreenDrag and event.index == _finger:
		_shade(event.position)
		accept_event()


func _shade(position: Vector2) -> void:
	var paper: Rect2 = _paper()
	if not paper.has_point(position):
		_previous = OUTSIDE
		return
	var grid: Vector2 = Vector2(_model.grid)
	var cell: Vector2i = Vector2i(((position - paper.position) / paper.size * grid).floor())
	cell = cell.clamp(Vector2i.ZERO, Vector2i(_model.grid) - Vector2i.ONE)
	var first: Vector2i = cell if _previous == OUTSIDE else _previous
	_previous = cell
	shaded.emit(first, cell)


func _paper() -> Rect2:
	var extent: Vector2 = (size - Vector2(32, 32)).max(Vector2.ONE)
	var width: float = minf(extent.x, extent.y * 1.65)
	var sheet: Vector2 = Vector2(width, width / 1.65)
	return Rect2((size - sheet) / 2.0, sheet)


func _draw() -> void:
	if _model.is_empty():
		return
	var paper: Rect2 = _paper()
	var unit: Vector2 = paper.size / Vector2(_model.grid)
	draw_rect(Rect2(Vector2.ZERO, size), Color("#263238"))
	draw_rect(paper, Color("#f4ecd8"))
	for cell: Vector2i in _model.covered:
		var tile: Rect2 = Rect2(paper.position + Vector2(cell) * unit, unit)
		draw_rect(tile, Color("#b7a792"))
		draw_line(tile.position + Vector2(0, tile.size.y), tile.position + Vector2(tile.size.x, 0),
			Color("#877866"), 1.0, true)
	for region: Dictionary in _model.regions:
		var bounds: Rect2i = region.bounds
		var area: Rect2 = Rect2(paper.position + Vector2(bounds.position) * unit, Vector2(bounds.size) * unit)
		draw_rect(area, Color("#786650"), false, 1.0)
		if not _model.impression.is_empty() and _model.impression.readings.has(region.id):
			_draw_reading(area, _model.impression.readings[region.id])


func _draw_reading(area: Rect2, reading: String) -> void:
	var font: Font = get_theme_default_font()
	var font_size: int = clampi(floori(area.size.y * 0.32), 1, 26)
	var width: float = maxf(area.size.x - 12.0, 1.0)
	var measured: float = font.get_string_size(reading, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	if measured > width:
		font_size = maxi(1, floori(font_size * width / measured))
	var baseline: float = (area.size.y - font.get_height(font_size)) * 0.5 + font.get_ascent(font_size)
	draw_string(font, area.position + Vector2(6.0, baseline), reading, HORIZONTAL_ALIGNMENT_CENTER,
		width, font_size, Color("#28211b"))
