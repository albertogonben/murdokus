extends RefCounted
## AC-05. Las pasadas y la selección de zona acumulan la misma máscara discreta.

class Region:
	extends RefCounted

	var id: String
	var bounds: Rect2i
	var reading: String

	func _init(region_id: String, area: Rect2i, impression: String = "") -> void:
		id = region_id
		bounds = area
		reading = impression


var _artifact_id: String
var _output_id: String
var _grid: Vector2i
var _threshold: int
var _regions: Dictionary[String, Rect2i] = {}
var _readings: Dictionary[String, String] = {}
var _cell_regions: Dictionary[Vector2i, String] = {}
var _covered: Dictionary[Vector2i, bool] = {}
var _valid: bool = false
var _revealed: bool = false


func _init(artifact_id: String, output_id: String, grid: Vector2i, regions: Array[Region],
		coverage_threshold: int) -> void:
	_artifact_id = artifact_id
	_output_id = output_id
	_grid = grid
	_threshold = coverage_threshold
	if artifact_id.is_empty() or output_id.is_empty() or grid.x <= 0 or grid.y <= 0:
		return
	if _threshold < 1 or _threshold > 100:
		return
	var sheet: Rect2i = Rect2i(Vector2i.ZERO, grid)
	for region: Region in regions:
		if region == null or region.id.is_empty() or _regions.has(region.id):
			return
		if not region.bounds.has_area() or not sheet.encloses(region.bounds):
			return
		for bounds: Rect2i in _regions.values():
			if bounds.intersects(region.bounds):
				return
		_regions[region.id] = region.bounds
		if not region.reading.strip_edges().is_empty():
			_readings[region.id] = region.reading
		for y: int in range(region.bounds.position.y, region.bounds.end.y):
			for x: int in range(region.bounds.position.x, region.bounds.end.x):
				_cell_regions[Vector2i(x, y)] = region.id
	_valid = not _readings.is_empty()


func is_valid() -> bool:
	return _valid


## Bresenham enumera las celdas entre dos muestras de un mismo gesto.
func shade_stroke(first: Vector2i, last: Vector2i) -> bool:
	var sheet: Rect2i = Rect2i(Vector2i.ZERO, _grid)
	if not _valid or _revealed or not sheet.has_point(first) or not sheet.has_point(last):
		return false
	var delta: Vector2i = (last - first).abs()
	var step: Vector2i = (last - first).sign()
	var cell: Vector2i = first
	var error: int = delta.x - delta.y
	while true:
		if _cell_regions.has(cell):
			_covered[cell] = true
		if cell == last:
			break
		var doubled: int = 2 * error
		if doubled > -delta.y:
			error -= delta.y
			cell.x += step.x
		if doubled < delta.x:
			error += delta.x
			cell.y += step.y
	return _reveal_if_covered()


## Alternativa sin arrastre. Cubre la zona pública seleccionada.
func shade_region(id: String) -> bool:
	if not _valid or _revealed or not _regions.has(id):
		return false
	var bounds: Rect2i = _regions[id]
	for y: int in range(bounds.position.y, bounds.end.y):
		for x: int in range(bounds.position.x, bounds.end.x):
			_covered[Vector2i(x, y)] = true
	return _reveal_if_covered()


func progress() -> Dictionary:
	var covered: Array[Vector2i] = _covered.keys()
	covered.sort()
	return {"artifact": _artifact_id, "covered": covered}


func restore(state: Dictionary) -> bool:
	var cells: Variant = state.get("covered")
	if not _valid or state.get("artifact") != _artifact_id or not cells is Array:
		return false
	var candidate: Dictionary[Vector2i, bool] = {}
	for cell: Variant in cells:
		if not cell is Vector2i or not _cell_regions.has(cell) or candidate.has(cell):
			return false
		candidate[cell] = true
	if _revealed and candidate != _covered:
		return false
	_covered = candidate
	_reveal_if_covered()
	return true


func view() -> Dictionary:
	var regions: Array[Dictionary] = []
	var counts: Dictionary[String, int] = _counts()
	var impression: Dictionary = {}
	if _valid:
		for id: String in _regions:
			regions.append({"id": id, "bounds": _regions[id], "covered": counts.get(id, 0)})
	if _revealed:
		impression = {"id": _output_id, "readings": _readings.duplicate()}
	return {"grid": _grid, "regions": regions, "covered": _covered.keys(), "impression": impression}


func _reveal_if_covered() -> bool:
	if _revealed:
		return false
	var counts: Dictionary[String, int] = _counts()
	for id: String in _readings:
		var bounds: Rect2i = _regions[id]
		if counts.get(id, 0) * 100 < bounds.get_area() * _threshold:
			return false
	_revealed = true
	return true


func _counts() -> Dictionary[String, int]:
	var counts: Dictionary[String, int] = {}
	for cell: Vector2i in _covered:
		var id: String = _cell_regions[cell]
		counts[id] = counts.get(id, 0) + 1
	return counts
