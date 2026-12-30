extends RefCounted

const Session = preload("res://src/domain/puzzles/impression_session.gd")


static func create(spanish: bool) -> Session:
	# Se arrancó el apunte de una entrega. La hoja inferior conserva las impresiones
	# de su punto de recogida y su hora. La franja del pliegue quedó en blanco.
	var regions: Array[Session.Region] = [
		Session.Region.new("top", Rect2i(0, 0, 10, 2),
			"Recogida en el patio interior" if spanish else "Pickup in the inner courtyard"),
		Session.Region.new("middle", Rect2i(0, 2, 10, 2)),
		Session.Region.new("bottom", Rect2i(0, 4, 10, 2), "07:40"),
	]
	return Session.new("DEMO-AC05-PAD-1", "DEMO-AC05-PICKUP-1", Vector2i(10, 6), regions, 85)
