extends RefCounted
## Borrador de un tablero disponible. La consulta entrega únicamente datos de presentación.

const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const Rules = preload("res://src/domain/spatial/public_board_rules.gd")

var _rules: Rules
var _public: Dictionary
var _history: Array[Dictionary] = [{"placements": {}, "notes": {}}]
var _cursor: int = 0


func _init(fixture: Fixture) -> void:
	_rules = Rules.new(fixture)
	var scenario: Dictionary = fixture.scenario()
	var suspects: Dictionary[String, String] = {}
	var cells: Dictionary[String, Dictionary] = {}
	for id: String in fixture.board().suspect_ids:
		suspects[id] = fixture.character_name(id)
	for cell: Dictionary in scenario.cells:
		cells[cell.id] = {
			"row": cell.row, "column": cell.column,
			"traversable": cell.traversable, "occupiable": cell.occupiable,
		}
	_public = {
		"state_id": fixture.state().id, "minute": fixture.state().minute,
		"width": scenario.width, "height": scenario.height,
		"suspects": suspects, "cells": cells,
	}


func view() -> Dictionary:
	var result: Dictionary = _public.duplicate(true)
	var draft: Dictionary = _history[_cursor].duplicate(true)
	result.placements = draft.placements
	result.notes = draft.notes
	result.complete = _rules.assess(draft.placements).is_complete()
	result.can_undo = _cursor > 0
	result.can_redo = _cursor + 1 < _history.size()
	return result


func progress() -> Dictionary:
	var draft: Dictionary = _history[_cursor].duplicate(true)
	draft.state_id = _public.state_id
	return draft


func restore(state: Dictionary) -> bool:
	var placements: Variant = state.get("placements")
	var notes: Variant = state.get("notes")
	if state.get("state_id") != _public.state_id or not placements is Dictionary or not notes is Dictionary:
		return false
	if not _rules.assess(placements).is_valid():
		return false
	for cell: Variant in notes:
		if not cell is String or not _public.cells.has(cell) or not notes[cell] is String:
			return false
	_history.assign([{"placements": placements.duplicate(), "notes": notes.duplicate()}])
	_cursor = 0
	return true


func place(suspect: String, cell: String) -> String:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	candidate.placements[suspect] = cell
	var assessment: Rules.Assessment = _rules.assess(candidate.placements)
	if assessment.is_valid():
		_record(candidate)
	return assessment.code


func remove(suspect: String) -> void:
	var candidate: Dictionary = _history[_cursor].duplicate(true)
	if candidate.placements.erase(suspect):
		_record(candidate)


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


func _record(candidate: Dictionary) -> void:
	if candidate == _history[_cursor]:
		return
	_cursor += 1
	_history.resize(_cursor)
	_history.append(candidate)
