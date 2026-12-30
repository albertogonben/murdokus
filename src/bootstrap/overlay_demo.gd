extends RefCounted

const Session = preload("res://src/domain/puzzles/overlay_session.gd")


static func supports(spanish: bool) -> Array[Session]:
	var note: Array[Dictionary] = [
		{"bounds": Rect2i(1600, 2200, 4100 if spanish else 3500, 900),
			"text": "Entrada de servicio" if spanish else "Service entrance"},
		{"bounds": Rect2i(4400, 5700, 2000, 900), "text": "18:30"},
	]
	var inventory: Array[Dictionary] = [
		{"bounds": Rect2i(2100, 3900, 3300 if spanish else 3800, 900),
			"text": "Caja azul" if spanish else "Blue container"},
		{"bounds": Rect2i(5100, 6300, 2600, 900), "text": "B-14"},
	]
	return [
		Session.new("DEMO-AC01-NOTE", note, [Rect2i(2300, 3700, 2600, 900)],
			0, Vector2i(600, -300), 150, Vector2i(-900, 900)),
		Session.new("DEMO-AC01-INVENTORY", inventory, [Rect2i(5400, 2200, 2500, 950)],
			180, Vector2i(-600, 300), 150, Vector2i(900, -900)),
	]
