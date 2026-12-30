extends RefCounted
## Comprueba una hipótesis únicamente con el tablero y sus casillas públicas.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const VICTIM_LIFE_STATUSES: Array[String] = ["alive", "dead", "unknown"]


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
var _victim_id: String
var _cells: Dictionary[String, Dictionary] = {}


func _init(fixture: Fixture) -> void:
	_suspects.assign(fixture.board().suspect_ids)
	_victim_id = fixture.victim_id()
	for cell: Dictionary in fixture.scenario().cells:
		_cells[cell.id] = cell


func assess(assignments: Dictionary, victim_hypothesis: Dictionary = {}) -> Assessment:
	for id: Variant in assignments:
		if not id is String or not _suspects.has(id):
			return Assessment.new("unknown_suspect", id if id is String else "")
	if not victim_hypothesis.is_empty():
		for key: Variant in victim_hypothesis:
			if key != "life_status" and key != "location_cell_id":
				return Assessment.new("invalid_victim_hypothesis", _victim_id)
		var status: Variant = victim_hypothesis.get("life_status")
		if not status is String or not VICTIM_LIFE_STATUSES.has(status):
			return Assessment.new("invalid_victim_status", _victim_id)
	var participants: Array[String] = _suspects
	var placements: Dictionary = assignments
	if victim_hypothesis.has("location_cell_id"):
		participants = _suspects.duplicate()
		participants.append(_victim_id)
		placements = assignments.duplicate()
		placements[_victim_id] = victim_hypothesis.location_cell_id
	var result: Assessment = Assessment.new()
	var occupied_cells: Dictionary[String, String] = {}
	var occupied_rows: Dictionary[int, String] = {}
	var occupied_columns: Dictionary[int, String] = {}
	for id: String in participants:
		if not placements.has(id):
			result.missing_suspect_ids.append(id)
			continue
		var cell_id: Variant = placements[id]
		if not cell_id is String or not _cells.has(cell_id):
			return Assessment.new("unknown_cell", id)
		var cell: Dictionary = _cells[cell_id]
		if not cell.occupiable:
			return Assessment.new("unoccupiable_cell", id)
		if occupied_cells.has(cell_id):
			return Assessment.new("duplicate_cell", id, occupied_cells[cell_id])
		if occupied_rows.has(cell.row):
			return Assessment.new("duplicate_row", id, occupied_rows[cell.row])
		if occupied_columns.has(cell.column):
			return Assessment.new("duplicate_column", id, occupied_columns[cell.column])
		occupied_cells[cell_id] = id
		occupied_rows[cell.row] = id
		occupied_columns[cell.column] = id
	return result
