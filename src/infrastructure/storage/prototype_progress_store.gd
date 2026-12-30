extends RefCounted
## Dos ranuras locales. Una escritura interrumpida conserva la última instantánea aceptada.

const VERSION: int = 1
const MAX_FILE_BYTES: int = 1048576
const DIGEST_BYTES: int = 32

var _path: String
var _last_slot: int = -1
var _revision: int = 0


func _init(path: String) -> void:
	_path = path


func candidates() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for slot: int in range(2):
		var saved: Dictionary = _read(slot)
		if not saved.is_empty():
			result.append(saved)
	result.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.revision > b.revision)
	return result


func accept(saved: Dictionary) -> void:
	_last_slot = saved.slot
	_revision = saved.revision


func save(state: Dictionary) -> bool:
	var slot: int = 0 if _last_slot != 0 else 1
	if not _can_overwrite(slot):
		return false
	var revision: int = _revision + 1
	var payload: PackedByteArray = var_to_bytes({"version": VERSION, "revision": revision, "state": state})
	if payload.is_empty() or payload.size() + DIGEST_BYTES > MAX_FILE_BYTES:
		return false
	var file: FileAccess = FileAccess.open(_slot_path(slot), FileAccess.WRITE)
	if file == null:
		return false
	var written: bool = file.store_buffer(_digest(payload)) and file.store_buffer(payload)
	file.close()
	if not written:
		return false
	var saved: Dictionary = _read(slot)
	if saved.is_empty() or saved.revision != revision or saved.state != state:
		return false
	accept(saved)
	return true


func _read(slot: int) -> Dictionary:
	var file: FileAccess = FileAccess.open(_slot_path(slot), FileAccess.READ)
	if file == null:
		return {}
	var data: Dictionary = _read_envelope(file)
	if data.get("version") != VERSION:
		return {}
	var revision: Variant = data.get("revision")
	var state: Variant = data.get("state")
	if not revision is int or revision < 1 or revision >= 9223372036854775807 or not state is Dictionary:
		return {}
	return {"revision": revision, "slot": slot, "state": state}


func _can_overwrite(slot: int) -> bool:
	var path: String = _slot_path(slot)
	if not FileAccess.file_exists(path):
		return true
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)
	if file == null or file.get_length() > MAX_FILE_BYTES:
		return false
	var version: Variant = _read_envelope(file).get("version")
	# Keep the accepted snapshot as a fallback if the other slot belongs to a newer version.
	return not (version is int and version > VERSION)


func _read_envelope(file: FileAccess) -> Dictionary:
	if file.get_length() <= DIGEST_BYTES or file.get_length() > MAX_FILE_BYTES:
		return {}
	var digest: PackedByteArray = file.get_buffer(DIGEST_BYTES)
	var payload: PackedByteArray = file.get_buffer(file.get_length() - DIGEST_BYTES)
	if _digest(payload) != digest:
		return {}
	var data: Variant = bytes_to_var(payload)
	return data if data is Dictionary else {}


func _slot_path(slot: int) -> String:
	return "%s.%d" % [_path, slot]


func _digest(payload: PackedByteArray) -> PackedByteArray:
	var context: HashingContext = HashingContext.new()
	context.start(HashingContext.HASH_SHA256)
	context.update(payload)
	return context.finish()
