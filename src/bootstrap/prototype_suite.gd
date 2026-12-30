extends MarginContainer
## Composición de la muestra F3. Cada prototipo sigue usando sus propias reglas y sesión.

const Loader = preload("res://src/infrastructure/content/json_content_loader.gd")
const Schema = preload("res://src/infrastructure/content/public_content_schema.gd")
const Store = preload("res://src/infrastructure/storage/prototype_progress_store.gd")
const Draft = preload("res://src/application/investigation/board_draft.gd")
const Fixture = preload("res://src/domain/contracts/public_board_fixture.gd")
const Board = preload("res://src/presentation/screens/provisional_board.gd")
const OverlaySession = preload("res://src/domain/puzzles/overlay_session.gd")
const ComparisonSession = preload("res://src/domain/puzzles/comparison_session.gd")
const ImpressionSession = preload("res://src/domain/puzzles/impression_session.gd")
const Overlay = preload("res://src/presentation/screens/overlay_prototype.gd")
const Comparison = preload("res://src/presentation/screens/comparison_prototype.gd")
const Impression = preload("res://src/presentation/screens/impression_prototype.gd")
const OverlayDemo = preload("res://src/bootstrap/overlay_demo.gd")
const ComparisonDemo = preload("res://src/bootstrap/comparison_demo.gd")
const ImpressionDemo = preload("res://src/bootstrap/impression_demo.gd")

const SCREENS: Array[String] = ["board", "ac01", "ac02", "ac05"]
const LABELS: Array[String] = ["F3_BOARD", "F3_OVERLAY", "F3_COMPARISON", "F3_IMPRESSION"]
const LOCALES: Array[String] = ["es", "en"]
const PATH: String = "user://f3-prototype-9x9"
const LEGACY_PATH: String = "user://f3-prototype"
const BOARD_PATH: String = "res://content/prototypes/board-9x9.json"


class Models:
	extends RefCounted

	var boards: Array[Draft] = []
	var overlays: Array[OverlaySession] = []
	var comparison: ComparisonSession
	var impression: ImpressionSession


var _store: Store
var _models: Models
var _locale: String
var _active: String = "board"
var _initial_screen: String
var _legacy_path: String
var _board_moment: int = 0
var _last_saved: Dictionary = {}
var _save_status: String = ""
var _picker: OptionButton
var _language: OptionButton
var _save: Button
var _status: Label
var _host: Control
var _views: Dictionary[String, Control] = {}


func _init(path: String = PATH, initial_screen: String = "", legacy_path: String = "") -> void:
	_store = Store.new(path)
	_initial_screen = initial_screen
	_legacy_path = legacy_path


func _ready() -> void:
	_locale = "es" if TranslationServer.get_locale().begins_with("es") else "en"
	for saved: Dictionary in _store.candidates():
		if _restore(saved.state):
			_store.accept(saved)
			_last_saved = _snapshot()
			break
	if _models == null and not _legacy_path.is_empty():
		# La muestra 3×3 usaba otra identidad de reparto y de plano.
		for saved: Dictionary in Store.new(_legacy_path).candidates():
			if _restore(saved.state, true):
				break
	if _models == null:
		_models = _create_models(_locale)
		if _models == null:
			return
	if SCREENS.has(_initial_screen):
		_active = _initial_screen
	TranslationServer.set_locale(_locale)
	_build_shell()
	_open(_active)


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_PAUSED and is_node_ready() and _models != null and _status != null:
		_save_progress()


func _create_models(locale: String) -> Models:
	var models: Models = Models.new()
	var loaded: Schema.Result = Loader.load_fixture(BOARD_PATH)
	if not loaded.ok():
		push_error("Prototipo: %s (%s)" % [loaded.code, loaded.path])
		return null
	for index: int in range(2):
		var moment: Fixture = loaded.fixture.at_moment("DEMO-9X9-%d" % index, index, 10 * index) as Fixture
		models.boards.append(Draft.new(moment))
	var spanish: bool = locale == "es"
	models.overlays = OverlayDemo.supports(spanish)
	models.comparison = ComparisonDemo.create(spanish)
	models.impression = ImpressionDemo.create(spanish)
	return models


func _restore(state: Dictionary, legacy: bool = false) -> bool:
	var locale: Variant = state.get("locale")
	var screen: Variant = state.get("screen")
	if not LOCALES.has(locale) or not SCREENS.has(screen):
		return false
	var models: Models = _create_models(locale)
	if models == null:
		return false
	var boards: Variant = state.get("boards")
	var moment: Variant = state.get("board_moment", 0)
	var overlays: Variant = state.get("overlays")
	var comparison: Variant = state.get("comparison")
	var impression: Variant = state.get("impression")
	if not legacy:
		if not moment is int or moment < 0 or moment >= models.boards.size():
			return false
		if not boards is Array or boards.size() != models.boards.size():
			return false
		for index: int in range(boards.size()):
			if not boards[index] is Dictionary or not models.boards[index].restore(boards[index]):
				return false
	if not overlays is Array or overlays.size() != models.overlays.size():
		return false
	if not comparison is Dictionary or not impression is Dictionary:
		return false
	for index: int in range(overlays.size()):
		if not overlays[index] is Dictionary or not models.overlays[index].restore(overlays[index]):
			return false
	if not models.comparison.restore(comparison) or not models.impression.restore(impression):
		return false
	_models = models
	_locale = locale
	_active = screen
	_board_moment = 0 if legacy else moment
	return true


func _snapshot() -> Dictionary:
	var boards: Array[Dictionary] = []
	for draft: Draft in _models.boards:
		boards.append(draft.progress())
	var overlays: Array[Dictionary] = []
	for overlay: OverlaySession in _models.overlays:
		overlays.append(overlay.progress())
	return {
		"locale": _locale, "screen": _active, "board_moment": _board_moment, "boards": boards, "overlays": overlays,
		"comparison": _models.comparison.progress(), "impression": _models.impression.progress(),
	}


func _build_shell() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 8)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	var bar: HBoxContainer = HBoxContainer.new()
	layout.add_child(bar)
	_picker = OptionButton.new()
	_picker.custom_minimum_size.y = 48
	_picker.item_selected.connect(func(index: int) -> void: _open(SCREENS[index]))
	bar.add_child(_picker)
	_language = OptionButton.new()
	_language.custom_minimum_size.y = 48
	_language.add_item("Español")
	_language.add_item("English")
	_language.item_selected.connect(_change_language)
	bar.add_child(_language)
	_save = Button.new()
	_save.custom_minimum_size.y = 48
	_save.pressed.connect(_save_progress)
	bar.add_child(_save)
	_status = Label.new()
	_status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bar.add_child(_status)
	_host = Control.new()
	_host.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(_host)
	_translate_shell()


func _translate_shell() -> void:
	_picker.clear()
	for key: String in LABELS:
		_picker.add_item(tr(key))
	_language.select(LOCALES.find(_locale))
	_save.text = tr("F3_SAVE")
	_status.text = "" if _save_status.is_empty() else tr(_save_status)


func _open(id: String) -> void:
	if _views.has(_active):
		_views[_active].hide()
	_active = id
	_picker.select(SCREENS.find(id))
	if not _views.has(id):
		var view: Control
		match id:
			"board":
				var board: Board = Board.new(_models.boards, _board_moment)
				board.moment_changed.connect(func(index: int) -> void: _board_moment = index)
				view = board
			"ac01":
				view = Overlay.new(_models.overlays)
			"ac02":
				view = Comparison.new(_models.comparison)
			"ac05":
				view = Impression.new(_models.impression)
		_views[id] = view
		_host.add_child(view)
		view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_views[id].show()


func _change_language(index: int) -> void:
	if _locale == LOCALES[index]:
		return
	var state: Dictionary = _snapshot()
	state.locale = LOCALES[index]
	var boards: Array[Draft] = _models.boards
	if not _restore(state):
		_language.select(LOCALES.find(_locale))
		return
	_models.boards = boards
	for view: Control in _views.values():
		_host.remove_child(view)
		view.queue_free()
	_views.clear()
	TranslationServer.set_locale(_locale)
	_save_status = ""
	_translate_shell()
	_open(_active)


func _save_progress() -> void:
	var state: Dictionary = _snapshot()
	var saved: bool = state == _last_saved or _store.save(state)
	if saved:
		_last_saved = state
	_save_status = "F3_SAVED" if saved else "F3_SAVE_FAILED"
	_status.text = tr(_save_status)
