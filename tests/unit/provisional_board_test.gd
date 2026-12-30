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
	_expect(view.size() == 11 and view.suspects.keys() == ["FIX-A", "FIX-B"]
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
	if _failures == 0:
		print("PASS F3-T05 (%d)" % _checks)
	quit(0 if _failures == 0 else 1)


func _expect(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		printerr("FAIL F3-T05 ", label)
