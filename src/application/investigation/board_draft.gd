extends RefCounted
## Borrador de un tablero disponible. La consulta entrega únicamente datos de presentación.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")

var _rules: Rules
var _public: Dictionary
var _history: Array[Dictionary] = [{"placements": {}, "notes": {}, "victim_hypothesis": {}}]
var _cursor: int = 0


func _init(fixture: Fixture) -> void:
	_rules = Rules.new(fixture)
	var scenario: Dictionary = fixture.scenario()
	var suspects: Dictionary[String, String] = {}
	var cells: Dictionary[String, Dictionary] = {}
	for id: String in fixture.board().suspect_ids:
		suspects[id] = fixture.character_name(id)
	var victim_id: String = fixture.victim_id()
	for cell: Dictionary in scenario.cells:
		cells[cell.id] = {
			"row": cell.row, "column": cell.column,
			"traversable": cell.traversable, "occupiable": cell.occupiable,
		}
		if cell.has("room_id"):
			cells[cell.id].room_id = cell.room_id
	_public = {
		"state_id": fixture.state().id, "minute": fixture.state().minute,
		"width": scenario.width, "height": scenario.height,
		"suspects": suspects, "cells": cells,
		"victim": {"id": victim_id, "name": fixture.character_name(victim_id)},
	}
	if scenario.has("room_ids"):
		var boundaries: Array[Dictionary] = []
		for edge: Dictionary in scenario.edges:
			if edge.boundary_kind == "wall" or edge.boundary_kind == "door":
				boundaries.append({
					"from_cell": edge.from_cell, "to_cell": edge.to_cell,
					"kind": edge.boundary_kind, "traversal_allowed": edge.traversal_allowed,
				})
		_public.boundaries = boundaries


func view() -> Dictionary:
	var result: Dictionary = _public.duplicate(true)
	var draft: Dictionary = _history[_cursor].duplicate(true)
	result.placements = draft.placements
	result.notes = draft.notes
	result.victim_hypothesis = draft.victim_hypothesis
	result.complete = _rules.assess(draft.placements, draft.victim_hypothesis).is_complete()
	result.can_undo = _cursor > 0
	result.can_redo = _cursor + 1 < _history.size()
	return result


func progress() -> Dictionary:
	var draft: Dictionary = _history[_cursor].duplicate(true)
	draft.state_id = _public.state_id
	if draft.victim_hypothesis.is_empty():
		draft.erase("victim_hypothesis")
	return draft


func restore(state: Dictionary) -> bool:
	var placements: Variant = state.get("placements")
	var notes: Variant = state.get("notes")
	var victim: Variant = state.get("victim_hypothesis", {})
	if state.get("state_id") != _public.state_id or not placements is Dictionary or not notes is Dictionary:
		return false
	if not victim is Dictionary or not _rules.assess(placements, victim).is_valid():
		return false
	for cell: Variant in notes:
		if not cell is String or not _public.cells.has(cell) or not notes[cell] is String:
			return false
	_history.assign([{
		"placements": placements.duplicate(), "notes": notes.duplicate(),
		"victim_hypothesis": victim.duplicate(),
	}])
	_cursor = 0
	return true


func place(suspect: String, cell: String) -> String:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	candidate.placements[suspect] = cell
	return _assess_and_record(candidate)


func remove(suspect: String) -> void:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	if candidate.placements.erase(suspect):
		_record(candidate)


func place_victim(cell: String) -> String:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	var victim: Dictionary = candidate.victim_hypothesis
	victim.location_cell_id = cell
	victim.life_status = victim.get("life_status", "unknown")
	return _assess_and_record(candidate)


func remove_victim() -> void:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	if candidate.victim_hypothesis.erase("location_cell_id"):
		_record(candidate)


func set_victim_life_status(status: String) -> String:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	candidate.victim_hypothesis.life_status = status
	return _assess_and_record(candidate)


func annotate(cell: String, note: String) -> void:
	if not _public.cells.has(cell):
		return
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	if note.is_empty():
		candidate.notes.erase(cell)
	else:
		candidate.notes[cell] = note
	_record(candidate)


func undo() -> void:
	_cursor = maxi(0, _cursor - 1)


func redo() -> void:
	_cursor = mini(_history.size() - 1, _cursor + 1)


func _assess_and_record(candidate: Dictionary) -> String:
	var assessment: Rules.Assessment = _rules.assess(candidate.placements, candidate.victim_hypothesis)
	if assessment.is_valid():
		_record(candidate)
	return assessment.code


func _record(candidate: Dictionary) -> void:
	if candidate == _history[_cursor]:
		return
	_cursor += 1
	_history.resize(_cursor)
	_history.append(candidate)
