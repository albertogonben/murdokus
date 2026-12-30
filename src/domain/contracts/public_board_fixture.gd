extends RefCounted
## Datos públicos del tablero, sin posiciones reales ni estado de la víctima.

const ContentCatalog = preload("res://src/domain/contracts/content_catalog.gd")

var _catalog: ContentCatalog
var _mission_id: String
var _scenario: Dictionary
var _state: Dictionary
var _board: Dictionary


func _init(catalog: ContentCatalog, data: Dictionary) -> void:
	_catalog = catalog
	_mission_id = data.mission_id
	_scenario = data.scenario.duplicate(true)
	_state = data.state.duplicate(true)
	_board = data.board.duplicate(true)


func mission() -> Dictionary:
	return _catalog.mission(_mission_id)


func character_name(id: String) -> String:
	return _catalog.character(id).get("name", "")


func scenario() -> Dictionary:
	return _scenario.duplicate(true)


func state() -> Dictionary:
	return _state.duplicate(true)


func board() -> Dictionary:
	return _board.duplicate(true)
