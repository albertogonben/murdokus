extends Node

const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Draft = preload("res://src/application/investigation/board_draft.gd")
const Board = preload("res://src/presentation/screens/provisional_board.gd")


func _ready() -> void:
	print(tr("BOOT_READY"))
	var drafts: Array[Draft] = []
	for path: String in ["res://content/prototypes/board-0.json", "res://content/prototypes/board-1.json"]:
		var loaded: Schema.Result = Loader.load_fixture(path)
		if not loaded.ok():
			push_error("Prototipo: %s (%s)" % [loaded.code, loaded.path])
			return
		drafts.append(Draft.new(loaded.fixture))
	var board: Board = Board.new(drafts)
	add_child(board)
	board.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
