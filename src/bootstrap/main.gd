extends Node

const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Draft = preload("res://src/application/investigation/board_draft.gd")
const Board = preload("res://src/presentation/screens/provisional_board.gd")
const Overlay = preload("res://src/presentation/screens/overlay_prototype.gd")
const OverlayDemo = preload("res://src/bootstrap/overlay_demo.gd")
const Comparison = preload("res://src/presentation/screens/comparison_prototype.gd")
const ComparisonDemo = preload("res://src/bootstrap/comparison_demo.gd")
const Impression = preload("res://src/presentation/screens/impression_prototype.gd")
const ImpressionDemo = preload("res://src/bootstrap/impression_demo.gd")


func _ready() -> void:
	print(tr("BOOT_READY"))
	if OS.get_cmdline_user_args().has("--ac01"):
		var overlay: Overlay = Overlay.new(OverlayDemo.supports(TranslationServer.get_locale().begins_with("es")))
		add_child(overlay)
		overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		return
	if OS.get_cmdline_user_args().has("--ac02"):
		var comparison: Comparison = Comparison.new(ComparisonDemo.create(
			TranslationServer.get_locale().begins_with("es")))
		add_child(comparison)
		comparison.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		return
	if OS.get_cmdline_user_args().has("--ac05"):
		var impression: Impression = Impression.new(ImpressionDemo.create(
			TranslationServer.get_locale().begins_with("es")))
		add_child(impression)
		impression.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		return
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
