extends RefCounted
## Validador de los formatos públicos. Acepta solo campos declarados.

const ContentCatalog = preload("res://src/domain/contracts/content_catalog.gd")
const PublicBoardFixture = preload("res://src/domain/contracts/public_board_fixture.gd")

const CATALOG_FIELDS: Dictionary = {
	"schema_version": TYPE_FLOAT, "missions": TYPE_ARRAY, "characters": TYPE_ARRAY,
	"localization": TYPE_DICTIONARY,
}
const MISSION_FIELDS: Dictionary = {
	"id": TYPE_STRING, "version": TYPE_STRING, "title_key": TYPE_STRING,
	"synopsis_key": TYPE_STRING, "character_refs": TYPE_ARRAY, "victim_ref": TYPE_STRING,
	"suspect_refs": TYPE_ARRAY,
}
const CHARACTER_FIELDS: Dictionary = {"id": TYPE_STRING, "name": TYPE_STRING}
const FIXTURE_FIELDS: Dictionary = {
	"schema_version": TYPE_FLOAT, "catalog": TYPE_DICTIONARY, "mission_id": TYPE_STRING,
	"scenario": TYPE_DICTIONARY, "state": TYPE_DICTIONARY, "board": TYPE_DICTIONARY,
}
const SCENARIO_FIELDS: Dictionary = {
	"id": TYPE_STRING, "version": TYPE_STRING, "width": TYPE_FLOAT, "height": TYPE_FLOAT,
	"cells": TYPE_ARRAY,
}
const EDGE_FIELDS: Dictionary = {
	"from_cell": TYPE_STRING, "to_cell": TYPE_STRING, "traversal_allowed": TYPE_BOOL,
}
const CELL_FIELDS: Dictionary = {
	"id": TYPE_STRING, "row": TYPE_FLOAT, "column": TYPE_FLOAT,
	"traversable": TYPE_BOOL, "occupiable": TYPE_BOOL,
}
const STATE_FIELDS: Dictionary = {"id": TYPE_STRING, "ordinal": TYPE_FLOAT, "minute": TYPE_FLOAT}
const BOARD_FIELDS: Dictionary = {
	"id": TYPE_STRING, "scenario_id": TYPE_STRING, "state_id": TYPE_STRING,
	"suspect_ids": TYPE_ARRAY, "public_rule_version": TYPE_STRING,
}
const SCHEMA_VERSION: int = 1
const SPATIAL_FIXTURE_VERSION: int = 2
const ZONED_FIXTURE_VERSION: int = 3
const INT_MAX: int = 2147483647


class Result:
	extends RefCounted

	var catalog: ContentCatalog
	var fixture: PublicBoardFixture
	var code: String = ""
	var path: String = ""
	var line: int = -1

	func ok() -> bool:
		return code.is_empty()

	func fail(code_value: String, path_value: String, line_value: int = -1) -> Result:
		code = code_value
		path = path_value
		line = line_value
		return self


var _result: Result


func catalog(value: Variant) -> Result:
	_result = Result.new()
	_result.catalog = _catalog(value, "$")
	return _result


func fixture(value: Variant) -> Result:
	_result = Result.new()
	if not _versioned(value, FIXTURE_FIELDS, "$", ZONED_FIXTURE_VERSION):
		return _result
	var data: Dictionary = value.duplicate(true)
	var content: ContentCatalog = _catalog(data.catalog, "$.catalog")
	if content == null:
		return _result
	var mission: Dictionary = content.mission(data.mission_id)
	if mission.is_empty():
		return _result.fail("unknown_ref", "$.mission_id")
	if not _scenario(data.scenario, int(data.schema_version)) or not _state(data.state):
		return _result
	var board: Dictionary = data.board
	if not _shape(board, BOARD_FIELDS, "$.board"):
		return _result
	if not _identifier(board.id, "$.board.id"):
		return _result
	if board.public_rule_version != "1":
		return _result.fail("unsupported_public_rule_version", "$.board.public_rule_version")
	if board.scenario_id != data.scenario.id:
		return _result.fail("unknown_ref", "$.board.scenario_id")
	if board.state_id != data.state.id:
		return _result.fail("unknown_ref", "$.board.state_id")
	var suspects: Dictionary = {}
	for id: String in mission.suspect_refs:
		suspects[id] = true
	if not _references(board.suspect_ids, suspects, "$.board.suspect_ids"):
		return _result
	if board.suspect_ids.size() != suspects.size():
		return _result.fail("invalid_roster", "$.board.suspect_ids")
	_result.fixture = PublicBoardFixture.new(content, data)
	return _result


func _catalog(value: Variant, path: String) -> ContentCatalog:
	if not _versioned(value, CATALOG_FIELDS, path):
		return null
	var data: Dictionary = value
	var characters: Dictionary = _index(data.characters, CHARACTER_FIELDS, path + ".characters")
	if not _result.ok():
		return null
	var missions: Dictionary = _index(data.missions, MISSION_FIELDS, path + ".missions")
	if not _result.ok():
		return null
	var localization: Dictionary = data.localization
	var languages: String = path + ".localization"
	if not _shape(localization, {"es": TYPE_DICTIONARY, "en": TYPE_DICTIONARY}, languages):
		return null
	for locale: String in ["es", "en"]:
		var entries: Dictionary = localization[locale]
		for key: String in entries:
			if not _identifier(key, languages + "." + locale):
				return null
			var entry: Variant = entries[key]
			if not entry is String or entry.strip_edges().is_empty():
				_result.fail("invalid_text", languages + "." + locale + "." + key)
				return null
	for i: int in range(data.characters.size()):
		var character: Dictionary = data.characters[i]
		if character.name.strip_edges().is_empty():
			_result.fail("invalid_text", "%s.characters[%d].name" % [path, i])
			return null
	for i: int in range(data.missions.size()):
		if not _mission(data.missions[i], characters, localization, "%s.missions[%d]" % [path, i]):
			return null
	return ContentCatalog.new(missions, characters, localization)


func _mission(data: Dictionary, characters: Dictionary, texts: Dictionary, path: String) -> bool:
	if not _identifier(data.version, path + ".version"):
		return false
	for field: String in ["title_key", "synopsis_key"]:
		var key: String = data[field]
		for locale: String in ["es", "en"]:
			if not texts[locale].has(key):
				_result.fail("unknown_text_key", "%s.%s.%s" % [path, field, locale])
				return false
	var refs: Array = data.character_refs
	if not _references(refs, characters, path + ".character_refs"):
		return false
	if not refs.has(data.victim_ref):
		_result.fail("unknown_ref", path + ".victim_ref")
		return false
	var suspect_pool: Dictionary = {}
	for id: String in refs:
		if id != data.victim_ref:
			suspect_pool[id] = true
	var suspects: Array = data.suspect_refs
	if not _references(suspects, suspect_pool, path + ".suspect_refs"):
		return false
	if suspects.is_empty():
		_result.fail("invalid_roster", path + ".suspect_refs")
		return false
	return true


func _scenario(data: Dictionary, version: int) -> bool:
	var path: String = "$.scenario"
	var fields: Dictionary = SCENARIO_FIELDS.duplicate()
	var cell_fields: Dictionary = CELL_FIELDS.duplicate()
	var zoned: bool = version == ZONED_FIXTURE_VERSION
	if version >= SPATIAL_FIXTURE_VERSION:
		fields["edges"] = TYPE_ARRAY
	if zoned:
		fields["room_ids"] = TYPE_ARRAY
		cell_fields["room_id"] = TYPE_STRING
	if not _shape(data, fields, path):
		return false
	if not _identifier(data.id, path + ".id") or not _identifier(data.version, path + ".version"):
		return false
	if not _integer(data.width, 1, INT_MAX, path + ".width"):
		return false
	if not _integer(data.height, 1, INT_MAX, path + ".height"):
		return false
	var rooms: Dictionary = {}
	if zoned:
		rooms = _room_ids(data.room_ids)
		if not _result.ok():
			return false
	var cells: Dictionary = _index(data.cells, cell_fields, path + ".cells")
	if not _result.ok():
		return false
	var coordinates: Dictionary = {}
	for i: int in range(data.cells.size()):
		var cell: Dictionary = data.cells[i]
		var item: String = "%s.cells[%d]" % [path, i]
		if zoned and not rooms.has(cell.room_id):
			_result.fail("unknown_ref", item + ".room_id")
			return false
		if not _integer(cell.row, 0, int(data.height) - 1, item + ".row"):
			return false
		if not _integer(cell.column, 0, int(data.width) - 1, item + ".column"):
			return false
		var point: Vector2i = Vector2i(int(cell.column), int(cell.row))
		if coordinates.has(point):
			_result.fail("duplicate_coordinate", item)
			return false
		coordinates[point] = true
		if cell.occupiable and not cell.traversable:
			_result.fail("invalid_cell_flags", item + ".occupiable")
			return false
		cell.row = point.y
		cell.column = point.x
	data.width = int(data.width)
	data.height = int(data.height)
	return version == SCHEMA_VERSION or _edges(data.edges, cells, zoned)


func _room_ids(values: Array) -> Dictionary:
	var rooms: Dictionary = {}
	if values.is_empty():
		_result.fail("empty_collection", "$.scenario.room_ids")
		return rooms
	for i: int in range(values.size()):
		var path: String = "$.scenario.room_ids[%d]" % i
		var id: Variant = values[i]
		if not id is String:
			_result.fail("invalid_type", path)
			return rooms
		if not _identifier(id, path):
			return rooms
		if rooms.has(id):
			_result.fail("duplicate_id", path)
			return rooms
		rooms[id] = true
	return rooms


func _edges(edges: Array, cells: Dictionary, zoned: bool) -> bool:
	var fields: Dictionary = EDGE_FIELDS.duplicate()
	if zoned:
		fields["boundary_kind"] = TYPE_STRING
	var seen: Dictionary[Vector2i, String] = {}
	var indices: Dictionary[String, int] = {}
	for id: String in cells:
		indices[id] = indices.size()
	for i: int in range(edges.size()):
		var path: String = "$.scenario.edges[%d]" % i
		if not _shape(edges[i], fields, path):
			return false
		var edge: Dictionary = edges[i]
		if not cells.has(edge.from_cell):
			_result.fail("unknown_ref", path + ".from_cell")
			return false
		if not cells.has(edge.to_cell):
			_result.fail("unknown_ref", path + ".to_cell")
			return false
		var origin: Dictionary = cells[edge.from_cell]
		var destination: Dictionary = cells[edge.to_cell]
		if not origin.traversable or not destination.traversable:
			_result.fail("untraversable_edge", path)
			return false
		var steps: int = absi(origin.row - destination.row) + absi(origin.column - destination.column)
		if steps != 1:
			_result.fail("nonorthogonal_edge", path)
			return false
		var pair: Vector2i = Vector2i(indices[edge.from_cell], indices[edge.to_cell])
		if seen.has(pair):
			_result.fail("duplicate_edge", path)
			return false
		var kind: String = edge.get("boundary_kind", "")
		if zoned:
			if kind not in ["open", "wall", "door"]:
				_result.fail("invalid_boundary_kind", path + ".boundary_kind")
				return false
			if (kind == "wall" and edge.traversal_allowed) or (kind == "open" and not edge.traversal_allowed):
				_result.fail("invalid_boundary_traversal", path + ".traversal_allowed")
				return false
			var reverse: Vector2i = Vector2i(pair.y, pair.x)
			if seen.has(reverse) and seen[reverse] != kind:
				_result.fail("inconsistent_boundary_kind", path + ".boundary_kind")
				return false
		seen[pair] = kind
	return true


func _state(data: Dictionary) -> bool:
	var path: String = "$.state"
	if not _shape(data, STATE_FIELDS, path) or not _identifier(data.id, path + ".id"):
		return false
	if not _integer(data.ordinal, 0, INT_MAX, path + ".ordinal"):
		return false
	if not _integer(data.minute, 0, INT_MAX, path + ".minute"):
		return false
	data.ordinal = int(data.ordinal)
	data.minute = int(data.minute)
	return true


func _versioned(value: Variant, fields: Dictionary, path: String,
		max_version: int = SCHEMA_VERSION) -> bool:
	if not value is Dictionary:
		_result.fail("invalid_type", path)
		return false
	if not value.has("schema_version"):
		_result.fail("missing_field", path + ".schema_version")
		return false
	if not _integer(value.schema_version, 1, INT_MAX, path + ".schema_version"):
		return false
	if value.schema_version > max_version:
		_result.fail("unsupported_schema_version", path + ".schema_version")
		return false
	return _shape(value, fields, path)


func _shape(value: Variant, fields: Dictionary, path: String) -> bool:
	if not value is Dictionary:
		_result.fail("invalid_type", path)
		return false
	for field: String in fields:
		if not value.has(field):
			_result.fail("missing_field", path + "." + field)
			return false
		var expected: int = fields[field]
		var actual: int = typeof(value[field])
		if actual != expected and not (expected == TYPE_FLOAT and actual == TYPE_INT):
			_result.fail("invalid_type", path + "." + field)
			return false
	if value.size() != fields.size():
		_result.fail("unexpected_field", path)
		return false
	return true


func _index(rows: Array, fields: Dictionary, path: String) -> Dictionary:
	var indexed: Dictionary = {}
	if rows.is_empty():
		_result.fail("empty_collection", path)
		return indexed
	for i: int in range(rows.size()):
		var item: String = "%s[%d]" % [path, i]
		if not _shape(rows[i], fields, item):
			return {}
		var id: String = rows[i].id
		if not _identifier(id, item + ".id"):
			return {}
		if indexed.has(id):
			_result.fail("duplicate_id", item + ".id")
			return {}
		indexed[id] = rows[i]
	return indexed


func _references(values: Array, allowed: Dictionary, path: String) -> bool:
	var seen: Dictionary = {}
	for i: int in range(values.size()):
		var item: String = "%s[%d]" % [path, i]
		var id: Variant = values[i]
		if not id is String:
			_result.fail("invalid_type", item)
			return false
		if not allowed.has(id):
			_result.fail("unknown_ref", item)
			return false
		if seen.has(id):
			_result.fail("duplicate_ref", item)
			return false
		seen[id] = true
	return true


func _identifier(value: String, path: String) -> bool:
	const ALLOWED: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_."
	if not value.is_empty():
		for symbol: String in value:
			if not ALLOWED.contains(symbol):
				_result.fail("invalid_id", path)
				return false
		return true
	_result.fail("invalid_id", path)
	return false


func _integer(value: Variant, lower: int, upper: int, path: String) -> bool:
	if not (value is int or value is float):
		_result.fail("invalid_type", path)
		return false
	var number: float = float(value)
	if not is_finite(number) or number < lower or number > upper or floor(number) != number:
		_result.fail("invalid_integer", path)
		return false
	return true
