extends RefCounted
## Grafo dirigido de conexiones públicas. Cada paso disponible cuesta una unidad.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const UNREACHABLE: int = -1
var _neighbors: Dictionary[String, Array] = {}


func _init(fixture: Fixture) -> void:
	var scenario: Dictionary = fixture.scenario()
	for cell: Dictionary in scenario.cells:
		if cell.traversable:
			_neighbors[cell.id] = []
	for edge: Dictionary in scenario.get("edges", []):
		if edge.traversal_allowed:
			_neighbors[edge.from_cell].append(edge.to_cell)


## Mapa de destinos alcanzables (incluido el origen), sin entradas para destinos aislados.
func distances_from(origin: String) -> Dictionary[String, int]:
	var distances: Dictionary[String, int] = {}
	if not _neighbors.has(origin):
		return distances
	distances[origin] = 0
	var queue: Array[String] = [origin]
	var head: int = 0
	while head < queue.size():
		var current: String = queue[head]
		head += 1
		for neighbor: String in _neighbors[current]:
			if not distances.has(neighbor):
				distances[neighbor] = distances[current] + 1
				queue.append(neighbor)
	return distances


func shortest_distance(origin: String, destination: String) -> int:
	return distances_from(origin).get(destination, UNREACHABLE)


## Longitud del recorrido suministrado. Admite vueltas y valida cada paso dirigido.
func route_length(route: Array[String]) -> int:
	if route.is_empty() or not _neighbors.has(route[0]):
		return UNREACHABLE
	for i: int in range(1, route.size()):
		if not _neighbors[route[i - 1]].has(route[i]):
			return UNREACHABLE
	return route.size() - 1
