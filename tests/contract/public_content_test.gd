extends SceneTree

const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const FIXTURE: String = "res://tests/fixtures/public_board.json"

var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	_catalog_load()
	_fixture_load()
	_rejected_files()
	_rejected_payloads()
	if _failures == 0:
		print("PASS F3-T02 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _catalog_load() -> void:
	var result: Schema.Result = Loader.load_catalog()
	_expect(result.ok() and result.catalog != null, "carga del catálogo de MIS-001")
	if not result.ok() or result.catalog == null:
		return
	var mission: Dictionary = result.catalog.mission("MIS-001")
	_expect(mission.get("version") == "0.2", "versión pública de MIS-001")
	_expect(mission.get("victim_ref") == "CH-001", "víctima pública")
	var expected: Array = ["CH-002", "CH-003", "CH-004", "CH-005",
		"CH-006", "CH-007", "CH-008", "CH-009"]
	_expect(mission.get("suspect_refs") == expected, "reparto exacto de sospechosos")
	_expect(result.catalog.character("CH-002").get("name") == "Adrián", "nombre UTF-8")
	_expect(result.catalog.text("es", "mission.title") == "El último brindis", "título ES")
	_expect(result.catalog.text("en", "mission.title") == "The Last Toast", "título EN")
	_expect(result.catalog.mission("MIS-404").is_empty(), "consulta de misión ausente")
	mission.suspect_refs.clear()
	_expect(result.catalog.mission("MIS-001").suspect_refs == expected, "copia del catálogo")


func _fixture_load() -> void:
	var result: Schema.Result = Loader.load_fixture(FIXTURE)
	_expect(result.ok() and result.fixture != null, "carga del fixture público")
	if not result.ok() or result.fixture == null:
		return
	var scene_data: Dictionary = result.fixture.scenario()
	var board: Dictionary = result.fixture.board()
	_expect(result.fixture.mission().id == "FIX-001", "misión sintética separada")
	_expect(result.fixture.victim_id() == "FIX-V" and not board.suspect_ids.has(result.fixture.victim_id()),
		"identidad pública de víctima en fixture v1, fuera del reparto obligatorio")
	_expect(board.scenario_id == scene_data.id, "referencia a escenario")
	_expect(board.state_id == result.fixture.state().id, "referencia a estado")
	_expect(board.suspect_ids == ["FIX-A", "FIX-B"], "fichas públicas")
	_expect(scene_data.width is int and scene_data.cells[1].column is int, "enteros de dominio")
	_expect(not scene_data.cells[1].occupiable, "casilla pública no ocupable")
	scene_data.cells[1].occupiable = true
	_expect(not result.fixture.scenario().cells[1].occupiable, "copia de geometría")


func _rejected_files() -> void:
	var missing: Schema.Result = Loader.load_catalog("res://tests/fixtures/absent.json")
	_rejected(missing, "file_open", "res://tests/fixtures/absent.json")
	var broken: Schema.Result = Loader.load_catalog("res://tests/fixtures/invalid_catalog.json")
	_rejected(broken, "invalid_json", "$")
	_expect(broken.line >= 0, "línea de error JSON")


func _rejected_payloads() -> void:
	var source: Variant = JSON.parse_string(FileAccess.get_file_as_string(FIXTURE))
	_expect(source is Dictionary, "fuente de las mutaciones")
	if not source is Dictionary:
		return
	var cases: Array = [
		[["schema_version"], 4, "unsupported_schema_version", "$.schema_version"],
		[["board", "public_rule_version"], "2", "unsupported_public_rule_version", "$.board.public_rule_version"],
		[["board", "state_id"], "MISSING", "unknown_ref", "$.board.state_id"],
		[["board", "scenario_id"], "MISSING", "unknown_ref", "$.board.scenario_id"],
		[["board", "suspect_ids"], ["FIX-A", "FIX-A"], "duplicate_ref", "$.board.suspect_ids[1]"],
		[["board", "suspect_ids"], ["FIX-A"], "invalid_roster", "$.board.suspect_ids"],
		[["board", "hidden_solution"], "private", "unexpected_field", "$.board"],
		[["state", "victim_life_status"], "dead", "unexpected_field", "$.state"],
		[["state", "victim_cell_id"], "A1", "unexpected_field", "$.state"],
		[["catalog", "characters", 1, "id"], "FIX-V", "duplicate_id", "$.catalog.characters[1].id"],
		[["catalog", "characters", 1, "id"], "ID con espacios", "invalid_id", "$.catalog.characters[1].id"],
		[["catalog", "missions", 0, "suspect_refs"], ["FIX-V"], "unknown_ref", "$.catalog.missions[0].suspect_refs[0]"],
		[["catalog", "missions", 0, "victim_ref"], "MISSING", "unknown_ref", "$.catalog.missions[0].victim_ref"],
		[["catalog", "localization", "en"], {}, "unknown_text_key", "$.catalog.missions[0].title_key.en"],
		[["scenario", "cells", 0, "row"], 0.5, "invalid_integer", "$.scenario.cells[0].row"],
		[["scenario", "cells", 0, "row"], 2, "invalid_integer", "$.scenario.cells[0].row"],
		[["scenario", "cells", 0, "traversable"], "true", "invalid_type", "$.scenario.cells[0].traversable"],
		[["scenario", "cells", 1, "column"], 0, "duplicate_coordinate", "$.scenario.cells[1]"],
		[["scenario", "cells", 1, "occupiable"], true, "invalid_cell_flags", "$.scenario.cells[1].occupiable"],
	]
	var schema: Schema = Schema.new()
	for example: Array in cases:
		var candidate: Dictionary = source.duplicate(true)
		_replace(candidate, example[0], example[1])
		_rejected(schema.fixture(candidate), example[2], example[3])

	var missing: Dictionary = source.duplicate(true)
	missing.board.erase("id")
	_rejected(schema.fixture(missing), "missing_field", "$.board.id")
	var accepted: Schema.Result = schema.fixture(source)
	_expect(accepted.ok() and accepted.fixture != null, "reutilización tras rechazo")
	_expect(source.scenario.cells[0].row is float, "validador no modifica la fuente")


func _replace(data: Dictionary, path: Array, value: Variant) -> void:
	var container: Variant = data
	for i: int in range(path.size() - 1):
		container = container[path[i]]
	container[path.back()] = value


func _rejected(result: Schema.Result, code: String, path: String) -> void:
	_expect(not result.ok() and result.code == code and result.path == path
		and result.catalog == null and result.fixture == null,
		"%s @ %s (obtenido %s @ %s)" % [code, path, result.code, result.path])


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T02 ", label)
