extends RefCounted

const Session = preload("res://src/domain/puzzles/comparison_session.gd")


static func create(spanish: bool) -> Session:
	# Dos apuntes de un traslado sintético. Se reprogramó la salida y se reasignó
	# el punto de entrega. La referencia y la cantidad se mantienen al copiar el apunte.
	var time: String = "Hora de salida" if spanish else "Departure time"
	var place: String = "Punto de entrega" if spanish else "Delivery point"
	var reference: String = "Referencia" if spanish else "Reference"
	var packages: String = "Bultos" if spanish else "Packages"
	var left: Array[Session.Field] = [
		Session.Field.new("reference", reference, "R-024", "R-024"),
		Session.Field.new("time", time, "18:30", "18:30"),
		Session.Field.new("place", place, "east", "Muelle este" if spanish else "East dock"),
		Session.Field.new("packages", packages, "4", "04"),
	]
	var right: Array[Session.Field] = [
		Session.Field.new("packages", packages, "4", "4"),
		Session.Field.new("place", place, "covered", "Recepción del almacén cubierto" if spanish else "Reception at the covered warehouse"),
		Session.Field.new("reference", reference, "R-024", "R-024"),
		Session.Field.new("time", time, "19:15", "19:15"),
	]
	return Session.new("DEMO-AC02-TRANSFER-1", left, right)
