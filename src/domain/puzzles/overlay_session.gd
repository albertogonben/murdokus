extends RefCounted
## AC-01. Coordenadas normalizadas del soporte, con origen de giro en su centro.

const SIZE: int = 10000
const CENTER: Vector2i = Vector2i(5000, 5000)
const LIMIT: int = 4000

var _id: String
var _regions: Array[Dictionary] = []
var _windows: Array[Rect2i] = []
var _decoys: Array[Rect2i] = []
var _angle: int
var _target: Vector2i
var _tolerance: int
var _offset: Vector2i
var _rotation: int = 0
var _revealed: bool = false


func _init(id: String, regions: Array[Dictionary], decoys: Array[Rect2i], angle: int,
		target: Vector2i, tolerance: int, start: Vector2i) -> void:
	_id = id
	_regions.assign(regions.duplicate(true))
	_decoys.assign(decoys)
	_angle = angle
	_target = target
	_tolerance = tolerance
	_offset = start
	for region: Dictionary in _regions:
		var bounds: Rect2i = region.bounds
		_windows.append(_transform(bounds.grow(_tolerance), -_target if angle == 0 else _target, angle))


func move_to(offset: Vector2i) -> void:
	if not _revealed:
		_offset = offset.clamp(Vector2i(-LIMIT, -LIMIT), Vector2i(LIMIT, LIMIT))


func rotate() -> void:
	if not _revealed:
		_rotation = 180 - _rotation


## Devuelve true solo para la transición que produce el resultado instrumental.
func reveal() -> bool:
	if _revealed or not _matches(_offset, _rotation):
		return false
	_revealed = true
	return true


func progress() -> Dictionary:
	return {"support": _id, "offset": _offset, "rotation": _rotation, "revealed": _revealed}


func restore(state: Dictionary) -> bool:
	var offset: Variant = state.get("offset")
	var rotation: Variant = state.get("rotation")
	var revealed: Variant = state.get("revealed")
	if state.get("support") != _id or not offset is Vector2i or not rotation is int or not revealed is bool:
		return false
	if absi(offset.x) > LIMIT or absi(offset.y) > LIMIT or (rotation != 0 and rotation != 180):
		return false
	if revealed and not _matches(offset, rotation):
		return false
	_offset = offset
	_rotation = rotation
	_revealed = revealed
	return true


func view() -> Dictionary:
	var windows: Array[Rect2i] = _placed_windows(_offset, _rotation)
	var marks: Array[Vector2i] = []
	var mask_marks: Array[Vector2i] = []
	var regions: Array[Dictionary] = []
	for index: int in range(_windows.size()):
		var rect: Rect2i = _regions[index].bounds
		marks.append(rect.get_center())
		mask_marks.append(windows[index].get_center())
		if _revealed:
			regions.append(_regions[index].duplicate(true))
	return {
		"offset": _offset, "windows": windows, "marks": marks, "mask_marks": mask_marks,
		"rotation": _rotation, "regions": regions, "revealed": _revealed,
	}


func _matches(offset: Vector2i, angle: int) -> bool:
	if angle != _angle or absi(offset.x - _target.x) > _tolerance or absi(offset.y - _target.y) > _tolerance:
		return false
	var windows: Array[Rect2i] = _placed_windows(offset, angle)
	for index: int in range(windows.size()):
		if not windows[index].encloses(_regions[index].bounds):
			return false
		for decoy: Rect2i in _decoys:
			if windows[index].intersects(decoy):
				return false
		for other: int in range(_regions.size()):
			if other != index and windows[index].intersects(_regions[other].bounds):
				return false
	return true


func _placed_windows(offset: Vector2i, angle: int) -> Array[Rect2i]:
	var windows: Array[Rect2i] = []
	for window: Rect2i in _windows:
		windows.append(_transform(window, offset, angle))
	return windows


func _transform(rect: Rect2i, offset: Vector2i, angle: int) -> Rect2i:
	var position: Vector2i = rect.position if angle == 0 else CENTER * 2 - rect.end
	return Rect2i(position + offset, rect.size)
