extends Control

signal moved(offset: Vector2i)

var model: Dictionary = {}
var _mouse_drag: bool = false
var _finger: int = -1
var _origin: Vector2
var _start: Vector2i


func show_model(data: Dictionary) -> void:
	model = data
	queue_redraw()


func cancel_drag() -> void:
	_mouse_drag = false
	_finger = -1


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		cancel_drag()
	elif what == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree():
		cancel_drag()


func _gui_input(event: InputEvent) -> void:
	if model.is_empty() or model.revealed:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and _finger < 0:
		_mouse_drag = event.pressed
		if _mouse_drag:
			_begin(event.position)
		accept_event()
	elif event is InputEventMouseMotion and _mouse_drag and _finger < 0:
		_move(event.position)
		accept_event()
	elif event is InputEventScreenTouch:
		if event.pressed and _finger < 0 and not _mouse_drag:
			_finger = event.index
			_begin(event.position)
			accept_event()
		elif not event.pressed and event.index == _finger:
			_finger = -1
			accept_event()
	elif event is InputEventScreenDrag and event.index == _finger:
		_move(event.position)
		accept_event()


func _begin(position: Vector2) -> void:
	_origin = position
	_start = model.offset


func _move(position: Vector2) -> void:
	moved.emit(_start + Vector2i(((position - _origin) * 10000.0 / _paper().size).round()))


func _paper() -> Rect2:
	var extent: Vector2 = (size - Vector2(32, 32)).max(Vector2.ONE)
	var width: float = minf(extent.x, extent.y * 1.45)
	var sheet: Vector2 = Vector2(width, width / 1.45)
	return Rect2((size - sheet) / 2.0, sheet)


func _map_rect(rect: Rect2i, paper: Rect2) -> Rect2:
	return Rect2(paper.position + Vector2(rect.position) * paper.size / 10000.0,
		Vector2(rect.size) * paper.size / 10000.0)


func _draw() -> void:
	if model.is_empty():
		return
	var paper: Rect2 = _paper()
	draw_rect(Rect2(Vector2.ZERO, size), Color("#1b242e"))
	draw_rect(paper, Color("#f6ecd7"))
	var offset: Vector2i = model.offset
	var sheet: Rect2i = Rect2i(offset, Vector2i(10000, 10000))
	var mask: Rect2i = sheet.intersection(Rect2i(0, 0, 10000, 10000))
	var windows: Array[Rect2i] = []
	for window: Rect2i in model.windows:
		var visible_window: Rect2i = mask.intersection(window)
		if visible_window.has_area():
			windows.append(visible_window)
	_draw_mask(paper, mask, windows)
	for index: int in range(model.marks.size()):
		_mark(paper, model.marks[index], index, Color("#482910"), false)
		_mark(paper, model.mask_marks[index], index, Color("#f0ad57"), true)
	for region: Dictionary in model.regions:
		var bounds: Rect2 = _map_rect(region.bounds, paper)
		draw_rect(bounds, Color("#fff9eb"))
		var font: Font = get_theme_default_font()
		var font_size: int = maxi(1, floori(bounds.size.y * 0.8))
		var measured: float = font.get_string_size(region.text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		if measured > bounds.size.x:
			font_size = maxi(1, floori(float(font_size) * bounds.size.x / measured))
		draw_string(font, bounds.position + Vector2(0, bounds.size.y * 0.78), region.text,
			HORIZONTAL_ALIGNMENT_CENTER, bounds.size.x, font_size, Color("#27251f"))


func _draw_mask(paper: Rect2, mask: Rect2i, windows: Array[Rect2i]) -> void:
	var xs: Array[int] = [mask.position.x, mask.end.x]
	var ys: Array[int] = [mask.position.y, mask.end.y]
	for hole: Rect2i in windows:
		xs.append_array([hole.position.x, hole.end.x])
		ys.append_array([hole.position.y, hole.end.y])
	xs.sort()
	ys.sort()
	for x: int in range(xs.size() - 1):
		for y: int in range(ys.size() - 1):
			var tile: Rect2i = Rect2i(xs[x], ys[y], xs[x + 1] - xs[x], ys[y + 1] - ys[y])
			if tile.has_area() and not _inside_window(tile, windows):
				draw_rect(_map_rect(tile, paper), Color("#536d79"))
	for hole: Rect2i in windows:
		draw_rect(_map_rect(hole, paper), Color("#e6bc76"), false, 2)


func _inside_window(tile: Rect2i, windows: Array[Rect2i]) -> bool:
	for hole: Rect2i in windows:
		if hole.encloses(tile):
			return true
	return false


func _mark(paper: Rect2, point: Vector2i, index: int, tint: Color, ring: bool) -> void:
	var center: Vector2 = paper.position + Vector2(point) * paper.size / 10000.0
	var radius: float = 4.0 + index * 3.0
	if paper.has_point(center):
		draw_circle(center, radius, tint, not ring, 2, true)
