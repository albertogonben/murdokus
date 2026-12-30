extends RefCounted
## Adapta archivos UTF-8 y el parser JSON al contrato de contenido.

const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const MISSION_CATALOG_PATH: String = "res://content/missions/MIS-001/catalog.json"


static func load_catalog(path: String = MISSION_CATALOG_PATH) -> Schema.Result:
	return _load(path, false)


static func load_fixture(path: String) -> Schema.Result:
	return _load(path, true)


static func _load(path: String, fixture: bool) -> Schema.Result:
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return Schema.Result.new().fail("file_open", path)
	var parser: JSON = JSON.new()
	if parser.parse(file.get_as_text()) != OK:
		return Schema.Result.new().fail("invalid_json", "$", parser.get_error_line())
	var schema: Schema = Schema.new()
	return schema.fixture(parser.data) if fixture else schema.catalog(parser.data)
