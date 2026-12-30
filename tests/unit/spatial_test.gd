extends SceneTree

const Graph = preload("res://src/domain/spatial/spatial_graph.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")
const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const PATH: String = "res://tests/fixtures/public_spatial_board.json"
var _checks: int = 0
var _failures: int = 0


func _initialize() -> void:
	var result: Schema.Result = Loader.load_fixture(PATH)
	_expect(result.ok() and result.fixture != null, "carga del grafo: %s %s" % [result.code, result.path])
	if result.ok() and result.fixture != null:
		_distances(Graph.new(result.fixture))
		_placements(Rules.new(result.fixture))
	_bad_edges()
	var legacy: Schema.Result = Loader.load_fixture("res://tests/fixtures/public_board.json")
	_expect(legacy.ok() and legacy.fixture != null, "lectura de fixture v1")
	if legacy.fixture != null:
		_expect(Graph.new(legacy.fixture).distances_from("A1") == {"A1": 0}, "v1 sin aristas implícitas")
	if _failures == 0:
		print("PASS F3-T03 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _distances(graph: Graph) -> void:
	_expect(graph.distances_from("A1") == {"A1": 0, "B1": 1, "B2": 2, "A2": 3, "B3": 3},
		"BFS con desvío, ciclo, paso sin ocupación y desconectados")
	_expect(graph.shortest_distance("A2", "A1") == 3, "sentido inverso por conexiones declaradas")
	_expect(graph.shortest_distance("B3", "B2") == Graph.UNREACHABLE, "arista unidireccional")
	_expect(graph.shortest_distance("A1", "C3") == Graph.UNREACHABLE, "adyacencia sin acceso explícito")
	_expect(graph.shortest_distance("C3", "C3") == 0, "origen aislado")
	_expect(graph.shortest_distance("A3", "A3") == Graph.UNREACHABLE, "obstáculo excluido del grafo")
	_expect(graph.distances_from("NADA").is_empty(), "origen desconocido")
	_expect(graph.route_length(["A1", "A2"]) == Graph.UNREACHABLE, "puerta cerrada")
	_expect(graph.route_length(["B3", "B2"]) == Graph.UNREACHABLE, "recorrido en sentido inverso")
	_expect(graph.route_length(["A1", "B1", "A1", "B1", "B2", "A2"]) == 5,
		"recorrido documentado más largo que el mínimo")
	_expect(graph.route_length(["A1"]) == 0 and graph.route_length([]) == Graph.UNREACHABLE,
		"recorridos unitario y vacío")


func _placements(rules: Rules) -> void:
	var empty: Rules.Assessment = rules.assess({})
	_expect(empty.is_valid() and not empty.is_complete() and empty.missing_suspect_ids == ["FIX-A", "FIX-B"],
		"borrador vacío")
	var partial: Rules.Assessment = rules.assess({"FIX-A": "A1"})
	_expect(partial.is_valid() and not partial.is_complete() and partial.missing_suspect_ids == ["FIX-B"],
		"borrador parcial")
	_expect(rules.assess({"FIX-A": "A1", "FIX-B": "B3"}).is_complete(), "primera colocación completa")
	_expect(rules.assess({"FIX-A": "A2", "FIX-B": "B1"}).is_complete(), "otra colocación igualmente completa")
	var cases: Array = [
		[{"FIX-A": "A1", "FIX-V": "A2"}, "unknown_suspect"],
		[{"FIX-A": "A1", "FIX-B": "NADA"}, "unknown_cell"],
		[{"FIX-B": 1}, "unknown_cell"],
		[{"FIX-B": "A3"}, "unoccupiable_cell"],
		[{"FIX-B": "B2"}, "unoccupiable_cell"],
		[{"FIX-B": "A1", "FIX-A": "A1"}, "duplicate_cell", "FIX-A"],
		[{"FIX-B": "B3", "FIX-A": "B1"}, "duplicate_row", "FIX-A"],
		[{"FIX-B": "B1", "FIX-A": "A1"}, "duplicate_column", "FIX-A"],
	]
	for example: Array in cases:
		var result: Rules.Assessment = rules.assess(example[0])
		_expect(not result.is_valid() and not result.is_complete() and result.code == example[1]
			and result.suspect_id == ("FIX-V" if example[1] == "unknown_suspect" else "FIX-B")
			and result.conflicting_suspect_id == (example[2] if example.size() == 3 else ""), example[1])


func _bad_edges() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(PATH))
	_expect(data is Dictionary, "fuente del fixture")
	if not data is Dictionary:
		return
	var cases: Array = [
		[{"from_cell": "A1", "to_cell": "NADA", "traversal_allowed": true}, "unknown_ref", ".to_cell"],
		[{"from_cell": "A2", "to_cell": "A3", "traversal_allowed": true}, "untraversable_edge", ""],
		[{"from_cell": "A1", "to_cell": "B2", "traversal_allowed": true}, "nonorthogonal_edge", ""],
		[{"from_cell": "A1", "to_cell": "A1", "traversal_allowed": true}, "nonorthogonal_edge", ""],
		[{"from_cell": "A1", "to_cell": "A2", "traversal_allowed": true}, "duplicate_edge", ""],
		[{"from_cell": "A1", "to_cell": "A2", "traversal_allowed": "true"}, "invalid_type", ".traversal_allowed"],
	]
	for example: Array in cases:
		var candidate: Dictionary = data.duplicate(true)
		var index: int = candidate.scenario.edges.size()
		candidate.scenario.edges.append(example[0])
		var rejected: Schema.Result = Schema.new().fixture(candidate)
		_expect(rejected.fixture == null and rejected.code == example[1]
			and rejected.path == "$.scenario.edges[%d]%s" % [index, example[2]], example[1])
	var missing: Dictionary = data.duplicate(true)
	missing.scenario.erase("edges")
	var result: Schema.Result = Schema.new().fixture(missing)
	_expect(result.code == "missing_field" and result.path == "$.scenario.edges", "v2 requiere aristas explícitas")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T03 ", label)
