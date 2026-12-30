extends RefCounted
## Comprueba una hipótesis únicamente con el tablero y sus casillas públicas.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")


class Assessment:
	extends RefCounted

	var code: String
	var suspect_id: String
	var conflicting_suspect_id: String
	var missing_suspect_ids: Array[String] = []

	func _init(issue: String = "", suspect: String = "", conflict: String = "") -> void:
		code = issue
		suspect_id = suspect
		conflicting_suspect_id = conflict

	func is_valid() -> bool:
		return code.is_empty()

	func is_complete() -> bool:
		return is_valid() and missing_suspect_ids.is_empty()


var _suspects: Array[String] = []
var _cells: Dictionary[String, Dictionary] = {}


func _init(fixture: Fixture) -> void:
	_suspects.assign(fixture.board().suspect_ids)
	for cell: Dictionary in fixture.scenario().cells:
		_cells[cell.id] = cell


func assess(assignments: Dictionary) -> Assessment:
	for id: Variant in assignments:
		if not id is String or not _suspects.has(id):
			return Assessment.new("unknown_suspect", id if id is String else "")
	var result: Assessment = Assessment.new()
	var occupied_cells: Dictionary[String, String] = {}
	var occupied_rows: Dictionary[int, String] = {}
	var occupied_columns: Dictionary[int, String] = {}
	for suspect: String in _suspects:
		if not assignments.has(suspect):
			result.missing_suspect_ids.append(suspect)
			continue
		var cell_id: Variant = assignments[suspect]
		if not cell_id is String or not _cells.has(cell_id):
			return Assessment.new("unknown_cell", suspect)
		var cell: Dictionary = _cells[cell_id]
		if not cell.occupiable:
			return Assessment.new("unoccupiable_cell", suspect)
		if occupied_cells.has(cell_id):
			return Assessment.new("duplicate_cell", suspect, occupied_cells[cell_id])
		if occupied_rows.has(cell.row):
			return Assessment.new("duplicate_row", suspect, occupied_rows[cell.row])
		if occupied_columns.has(cell.column):
			return Assessment.new("duplicate_column", suspect, occupied_columns[cell.column])
		occupied_cells[cell_id] = suspect
		occupied_rows[cell.row] = suspect
		occupied_columns[cell.column] = suspect
	return result
