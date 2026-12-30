extends SceneTree

const Graph = preload("res://src/domain/spatial/spatial_graph.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")
const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const PATH: String = "res://tests/fixtures/public_spatial_board.json"
const CANDIDATE: String = "res://tests/fixtures/mis001_candidate_9x9.json"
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
	_candidate()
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


func _candidate() -> void:
	var loaded: Schema.Result = Loader.load_fixture(CANDIDATE)
	_expect(loaded.ok(), "carga del candidato 9×9: %s %s" % [loaded.code, loaded.path])
	if not loaded.ok():
		return
	var fixture: Fixture = loaded.fixture
	var scenario: Dictionary = fixture.scenario()
	_expect(scenario.width == 9 and scenario.height == 9 and scenario.cells.size() == 81,
		"81 coordenadas distintas dentro de la cuadrícula 9×9")
	var cell_rooms: Dictionary[String, String] = {}
	var rooms: Dictionary[String, String] = {}
	var walkable: int = 0
	var occupiable: int = 0
	for cell: Dictionary in scenario.cells:
		cell_rooms[cell.id] = cell.room_id
		rooms[cell.room_id] = cell.id
		walkable += int(cell.traversable)
		occupiable += int(cell.occupiable)
	_expect(rooms.size() == 8 and scenario.room_ids.size() == 8 and walkable == 79 and occupiable == 78,
		"ocho zonas y recuentos separados de tránsito y ocupación")
	var doors: Dictionary[String, int] = {}
	var cross_room_open_count: int = 0
	var walls: int = 0
	for edge: Dictionary in scenario.edges:
		if edge.boundary_kind == "door" and edge.traversal_allowed:
			var pair: String = cell_rooms[edge.from_cell] + "-" + cell_rooms[edge.to_cell]
			doors[pair] = doors.get(pair, 0) + 1
		if edge.boundary_kind == "wall":
			walls += 1
		if edge.boundary_kind == "open" and cell_rooms[edge.from_cell] != cell_rooms[edge.to_cell]:
			cross_room_open_count += 1
	var expected_pairs: Array = [
		["Z08", "Z07"], ["Z07", "Z03"], ["Z01", "Z03"], ["Z03", "Z02"],
		["Z01", "Z04"], ["Z03", "Z05"], ["Z04", "Z05"], ["Z05", "Z06"],
	]
	_expect(doors.size() == 16 and walls == 50 and cross_room_open_count == 0,
		"fronteras entre zonas delimitadas y ocho puertas en ambos sentidos")
	for pair: Array in expected_pairs:
		_expect(doors.get(pair[0] + "-" + pair[1], 0) == 1
			and doors.get(pair[1] + "-" + pair[0], 0) == 1, "conexión de zonas " + str(pair))
	var graph: Graph = Graph.new(fixture)
	for id: String in rooms.values():
		_expect(graph.distances_from(id).size() == walkable, "conectividad desde " + id)
	_expect(graph.route_length(["A3", "A4"]) == Graph.UNREACHABLE
		and graph.route_length(["A3", "B3", "B4", "A4"]) == 3
		and graph.shortest_distance("A3", "A4") == 3
		and graph.shortest_distance("A4", "A3") == 3, "pared conserva ambas celdas y exige rodear por la puerta")
	_expect(graph.route_length(["B3", "B4", "B5", "C5", "D5", "D6", "E6", "E7"]) == 7
		and graph.shortest_distance("B3", "E7") == 7, "ruta conocida entre jardín y despacho")
	_expect(graph.shortest_distance("E4", "E6") == 2 and graph.distances_from("B2").is_empty(),
		"paso por E5 y exclusión de B2 del grafo")
	_candidate_placements(fixture)
	_candidate_boundaries()


func _candidate_placements(fixture: Fixture) -> void:
	var rules: Rules = Rules.new(fixture)
	var suspects: Array = fixture.board().suspect_ids
	_expect(suspects.size() == 8 and fixture.victim_id() == "CH-001"
		and not suspects.has(fixture.victim_id()), "identidad opcional fuera de los ocho sospechosos")
	var examples: Array = [
		["A1", "B4", "C8", "D2", "E6", "F7", "G3", "H5", "I9"],
		["A4", "B3", "C9", "D1", "E6", "F7", "G2", "H5", "I8"],
	]
	for positions: Array in examples:
		var assignments: Dictionary = {}
		for i: int in range(suspects.size()):
			assignments[suspects[i]] = positions[i]
		_expect(rules.assess(assignments).is_complete(), "completitud de las ocho fichas exigidas")
		_expect(rules.assess(assignments, {"life_status": "unknown", "location_cell_id": positions[8]}).is_complete(),
			"configuración alternativa con víctima opcional en " + str(positions[8]))
	_expect(rules.assess({"CH-002": "E5"}).code == "unoccupiable_cell",
		"casilla de paso E5 rechaza ocupación")


func _candidate_boundaries() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(CANDIDATE))
	var cases: Array = [
		["cells", 0, "room_id", "outside", "unknown_ref"],
		["edges", 0, "boundary_kind", "window", "invalid_boundary_kind"],
		["edges", 0, "boundary_kind", "wall", "invalid_boundary_traversal"],
		["edges", 0, "traversal_allowed", false, "invalid_boundary_traversal"],
		["edges", 1, "boundary_kind", "door", "inconsistent_boundary_kind"],
		["edges", 0, "to_cell", "B2", "untraversable_edge"],
		["edges", 0, "to_cell", "A3", "nonorthogonal_edge"],
	]
	for example: Array in cases:
		var candidate: Dictionary = source.duplicate(true)
		candidate.scenario[example[0]][example[1]][example[2]] = example[3]
		var rejected: Schema.Result = Schema.new().fixture(candidate)
		_expect(rejected.fixture == null and rejected.code == example[4], "rechazo v3 " + str(example[4]))
	for edge: Dictionary in source.scenario.edges:
		if (edge.from_cell == "C5" and edge.to_cell == "D5") or (edge.from_cell == "D5" and edge.to_cell == "C5"):
			edge.traversal_allowed = false
	var closed: Schema.Result = Schema.new().fixture(source)
	_expect(closed.ok() and Graph.new(closed.fixture).shortest_distance("B3", "E7") == Graph.UNREACHABLE,
		"cerrar la puerta de terraza corta el paso entre jardín y despacho")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T03 ", label)
