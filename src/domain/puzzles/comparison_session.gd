extends RefCounted
## AC-02. Compara valores documentados por ID semántico y conserva el orden de cada versión.

class Field:
	extends RefCounted

	var id: String
	var label: String
	var value: String
	var display: String

	func _init(field_id: String, field_label: String, semantic_value: String, printed_value: String) -> void:
		id = field_id
		label = field_label
		value = semantic_value
		display = printed_value


var _id: String
var _left: Array[Dictionary] = []
var _right: Array[Dictionary] = []
var _fields: Dictionary[String, bool] = {}
var _differences: Dictionary[String, Dictionary] = {}
var _selected: Dictionary[String, bool] = {}
var _confirmed: bool = false
var _valid: bool = false


func _init(id: String, left: Array[Field], right: Array[Field]) -> void:
	_id = id
	var before: Dictionary[String, Field] = _index(left)
	var after: Dictionary[String, Field] = _index(right)
	if id.is_empty() or before.is_empty() or before.size() != after.size():
		return
	for field: Field in left:
		if not after.has(field.id):
			return
		_fields[field.id] = true
		if field.value != after[field.id].value:
			if field.display == after[field.id].display:
				return
			_differences[field.id] = {
				"id": field.id, "label": field.label, "before": field.display, "after": after[field.id].display,
			}
	if _differences.is_empty():
		return
	for field: Field in left:
		_left.append(_public_field(field))
	for field: Field in right:
		_right.append(_public_field(field))
	_valid = true


func is_valid() -> bool:
	return _valid


func toggle(field_id: String) -> void:
	if not _valid or _confirmed or not _fields.has(field_id):
		return
	if not _selected.erase(field_id):
		_selected[field_id] = true


## Solo la primera confirmación válida produce un resultado instrumental.
func confirm() -> bool:
	if not _valid or _confirmed or not _matches(_selected):
		return false
	_confirmed = true
	return true


func progress() -> Dictionary:
	var selection: Array[String] = _selected.keys()
	selection.sort()
	return {"comparison": _id, "selected": selection, "confirmed": _confirmed}


func restore(state: Dictionary) -> bool:
	var selection: Variant = state.get("selected")
	var confirmed: Variant = state.get("confirmed")
	if not _valid or state.get("comparison") != _id or not selection is Array or not confirmed is bool:
		return false
	var candidate: Dictionary[String, bool] = {}
	for field_id: Variant in selection:
		if not field_id is String or not _fields.has(field_id) or candidate.has(field_id):
			return false
		candidate[field_id] = true
	if confirmed and not _matches(candidate):
		return false
	_selected = candidate
	_confirmed = confirmed
	return true


func view() -> Dictionary:
	var observations: Array[Dictionary] = []
	if _confirmed:
		for field_id: String in _differences:
			observations.append(_differences[field_id].duplicate())
	return {
		"left": _left.duplicate(true), "right": _right.duplicate(true), "selected": _selected.keys(),
		"confirmed": _confirmed, "observations": observations,
	}


func _matches(selection: Dictionary[String, bool]) -> bool:
	if selection.size() != _differences.size():
		return false
	for field_id: String in selection:
		if not _differences.has(field_id):
			return false
	return true


func _index(fields: Array[Field]) -> Dictionary[String, Field]:
	var result: Dictionary[String, Field] = {}
	for field: Field in fields:
		if field == null or field.id.strip_edges().is_empty() or result.has(field.id):
			return {}
		if field.label.strip_edges().is_empty() or field.value.strip_edges().is_empty() or field.display.strip_edges().is_empty():
			return {}
		result[field.id] = field
	return result


func _public_field(field: Field) -> Dictionary:
	return {"id": field.id, "label": field.label, "display": field.display}
