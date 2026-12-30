extends RefCounted
## Catálogo público versionado. Los resultados son copias de datos validados.

var _missions: Dictionary
var _characters: Dictionary
var _localization: Dictionary


func _init(missions: Dictionary, characters: Dictionary, localization: Dictionary) -> void:
	_missions = missions.duplicate(true)
	_characters = characters.duplicate(true)
	_localization = localization.duplicate(true)


func mission(id: String) -> Dictionary:
	var record: Dictionary = _missions.get(id, {})
	return record.duplicate(true)


func character(id: String) -> Dictionary:
	var record: Dictionary = _characters.get(id, {})
	return record.duplicate(true)


func text(locale: String, key: String) -> String:
	var entries: Dictionary = _localization.get(locale, {})
	return entries.get(key, "")
