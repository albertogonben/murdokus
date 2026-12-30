extends SceneTree

const Board = preload("res://src/presentation/screens/provisional_board.gd")
const Draft = preload("res://src/application/investigation/board_draft.gd")
const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
var _failures: int = 0
var _checks: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	TranslationServer.set_locale("en")
	var drafts: Array[Draft] = []
	for index: int in range(2):
		var loaded: Schema.Result = Loader.load_fixture("res://content/prototypes/board-%d.json" % index)
		if not loaded.ok():
			printerr("FAIL F3-T05 fixture ", loaded.path)
			quit(1)
			return
		drafts.append(Draft.new(loaded.fixture))
	var board: Board = Board.new(drafts)
	root.add_child(board)
	_expect(board._status.text == "Hypothesis incomplete", "traducción y borrador inicial")
	board._tiles.A1.pressed.emit()
	board._place.pressed.emit()
	_expect(drafts[0].view().placements == {"FIX-A": "A1"}, "colocación por controles")
	board._note.text = "Revisar el acceso"
	board._save_note.pressed.emit()
	_expect(board._tiles.A1.text.contains("Has note"), "indicador público de nota")
	board._suspects.select(1)
	board._tiles.B1.pressed.emit()
	board._place.pressed.emit()
	_expect(board._status.text.contains("Column already occupied") and not drafts[0].view().placements.has("FIX-B"),
		"conflicto público sin mutación")
	board._tiles.B3.pressed.emit()
	board._place.pressed.emit()
	_expect(board._status.text == "Hypothesis complete", "completitud de primera hipótesis legal")
	board._moments.item_selected.emit(1)
	_expect(drafts[1].view().placements.is_empty() and board._note.text.is_empty(), "borradores independientes")
	board._tiles.A2.pressed.emit()
	board._place.pressed.emit()
	board._moments.item_selected.emit(0)
	board._tiles.A1.pressed.emit()
	_expect(board._note.text == "Revisar el acceso", "nota conservada al volver")
	board._remove.pressed.emit()
	_expect(not drafts[0].view().placements.has("FIX-A"), "retirada de ficha")
	board._undo.pressed.emit()
	_expect(drafts[0].view().complete, "deshacer retirada")
	board._redo.pressed.emit()
	_expect(not drafts[0].view().complete, "rehacer retirada")
	board._undo.pressed.emit()
	board._remove.pressed.emit()
	board._tiles.B3.pressed.emit()
	board._remove.pressed.emit()
	board._tiles.A2.pressed.emit()
	board._place.pressed.emit()
	board._suspects.select(1)
	board._tiles.B1.pressed.emit()
	board._place.pressed.emit()
	_expect(board._status.text == "Hypothesis complete", "segunda hipótesis distinta con el mismo aviso")
	var view: Dictionary = drafts[0].view()
	_expect(view.size() == 13 and view.suspects.keys() == ["FIX-A", "FIX-B"]
		and view.cells.A1.size() == 4 and not view.has("solution") and not view.has("edges"),
		"lista permitida de proyección")
	view.cells.A1.occupiable = false
	view.placements.clear()
	view.notes.clear()
	_expect(drafts[0].view().cells.A1.occupiable and drafts[0].view().complete
		and drafts[0].view().notes.has("A1"), "proyección aislada")
	var source: Dictionary = JSON.parse_string(
		FileAccess.get_file_as_string("res://content/prototypes/board-0.json"))
	for hidden_placement: String in ["A1", "A2"]:
		source.board["true_placements"] = {"FIX-A": hidden_placement}
		var rejected: Schema.Result = Schema.new().fixture(source)
		_expect(rejected.code == "unexpected_field" and rejected.fixture == null,
			"la solución privada no atraviesa el contrato público")
	_victim_hypothesis()
	if _failures == 0:
		print("PASS F3-T05 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _victim_hypothesis() -> void:
	var loaded: Schema.Result = Loader.load_fixture("res://content/prototypes/board-0.json")
	var draft: Draft = Draft.new(loaded.fixture)
	var other: Draft = Draft.new(Loader.load_fixture("res://content/prototypes/board-1.json").fixture)
	_expect(draft.view().victim == {"id": "FIX-V", "name": "Vera"}
		and draft.view().victim == other.view().victim and draft.view().victim_hypothesis.is_empty(),
		"identidad pública uniforme entre momentos")
	_expect(draft.place_victim("C3").is_empty()
		and draft.view().victim_hypothesis == {"life_status": "unknown", "location_cell_id": "C3"}
		and not draft.view().complete, "la ficha opcional comienza como desconocida y no completa el tablero")
	_expect(draft.place("FIX-A", "C3") == "duplicate_cell", "la víctima reserva su casilla")
	_expect(draft.place("FIX-A", "A2").is_empty() and draft.place("FIX-B", "B1").is_empty()
		and draft.view().complete, "los dos sospechosos completan el borrador con víctima")
	var initial: Dictionary = draft.progress()
	var conflicts: Dictionary = {
		"A2": "duplicate_cell", "A1": "duplicate_row", "B2": "unoccupiable_cell", "missing": "unknown_cell",
	}
	for cell: String in conflicts:
		_expect(draft.place_victim(cell) == conflicts[cell] and draft.progress() == initial,
			"colocación rechazada sin alterar borrador: " + cell)
	draft.remove("FIX-B")
	_expect(draft.place_victim("A1") == "duplicate_row", "exclusividad pública por fila")
	draft.remove("FIX-A")
	draft.place("FIX-A", "A1")
	_expect(draft.place_victim("B1") == "duplicate_column", "exclusividad pública por columna")
	_expect(draft.restore(initial), "restauración de borrador con víctima")
	for status: String in ["alive", "dead", "unknown", "dead"]:
		_expect(draft.set_victim_life_status(status).is_empty()
			and draft.view().victim_hypothesis.life_status == status and draft.view().complete,
			"estado hipotético aceptado sin afectar completitud: " + status)
	_expect(draft.set_victim_life_status("real") == "invalid_victim_status", "rechazo de estado ajeno al contrato")
	draft.remove_victim()
	_expect(draft.view().victim_hypothesis == {"life_status": "dead"} and draft.view().complete
		and other.view().victim_hypothesis.is_empty(), "retirada sin perder hipótesis de vida ni afectar otro momento")
	draft.undo()
	_expect(draft.view().victim_hypothesis.location_cell_id == "C3", "deshacer retirada de víctima")
	draft.redo()
	_expect(not draft.view().victim_hypothesis.has("location_cell_id"), "rehacer retirada de víctima")
	var saved: Dictionary = draft.progress()
	var restored: Draft = Draft.new(loaded.fixture)
	_expect(restored.restore(saved) and restored.progress() == saved and restored.view().complete,
		"ida y vuelta de la hipótesis sin ubicación")
	var projection: Dictionary = restored.view()
	projection.victim_hypothesis.life_status = "alive"
	projection.victim.name = "otro"
	_expect(restored.view().victim_hypothesis.life_status == "dead"
		and restored.view().victim.name == "Vera", "proyección de víctima aislada")
	for invalid: Variant in [null, {"life_status": 4}, {"life_status": "dead", "actual_cell": "C3"},
			{"life_status": "alive", "location_cell_id": "A1"}, {"life_status": "alive", "location_cell_id": ""}]:
		var corrupted: Dictionary = saved.duplicate(true)
		corrupted.victim_hypothesis = invalid
		_expect(not restored.restore(corrupted) and restored.progress() == saved,
			"restauración rechazada sin mutar el borrador")
	saved.erase("victim_hypothesis")
	_expect(restored.restore(saved) and restored.progress() == saved and restored.view().complete
		and restored.view().victim_hypothesis.is_empty(), "compatibilidad con progreso anterior a R02")


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T05 ", label)
