extends MarginContainer

signal moment_changed(index: int)

const Draft = preload("res://src/application/investigation/board_draft.gd")
const LIFE_STATUSES: Array[String] = ["unknown", "alive", "dead"]
const LIFE_LABELS: Array[String] = ["BOARD_LIFE_UNKNOWN", "BOARD_LIFE_ALIVE", "BOARD_LIFE_DEAD"]
const CELL_LABELS: Dictionary = {
	"unknown_suspect": "BOARD_UNKNOWN_SUSPECT", "unknown_cell": "BOARD_UNKNOWN_CELL",
	"unoccupiable_cell": "BOARD_BLOCKED", "duplicate_cell": "BOARD_DUPLICATE_CELL",
	"duplicate_row": "BOARD_DUPLICATE_ROW", "duplicate_column": "BOARD_DUPLICATE_COLUMN",
}

var _drafts: Array[Draft] = []
var _moment: int = 0
var _compact: bool
var _cell: String = ""
var _moments: OptionButton
var _suspects: OptionButton
var _life: OptionButton
var _grid: GridContainer
var _status: Label
var _selection: Label
var _note: LineEdit
var _place: Button
var _remove: Button
var _save_note: Button
var _undo: Button
var _redo: Button
var _tiles: Dictionary[String, Button] = {}


func _init(drafts: Array[Draft], initial_moment: int = 0) -> void:
	_drafts.assign(drafts)
	_moment = initial_moment


func _ready() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 16)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	_compact = _drafts[0].view().width >= 9
	var header: HBoxContainer = HBoxContainer.new()
	layout.add_child(header)
	var title: Label = Label.new()
	title.text = tr("BOARD_TITLE")
	title.add_theme_font_size_override("font_size", 28)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)
	_moments = OptionButton.new()
	_moments.custom_minimum_size.y = 48
	header.add_child(_moments)
	for draft: Draft in _drafts:
		_moments.add_item(tr("BOARD_MOMENT") % draft.view().minute)
	_moments.item_selected.connect(select_moment)
	var columns: HBoxContainer = HBoxContainer.new()
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	columns.add_theme_constant_override("separation", 20)
	layout.add_child(columns)
	var scroll: ScrollContainer = ScrollContainer.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.follow_focus = true
	columns.add_child(scroll)
	_grid = GridContainer.new()
	_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if _compact:
		_grid.add_theme_constant_override("h_separation", 1)
		_grid.add_theme_constant_override("v_separation", 1)
	scroll.add_child(_grid)
	var action_scroll: ScrollContainer = ScrollContainer.new()
	if _compact:
		action_scroll.custom_minimum_size.x = 280
	else:
		action_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	action_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	action_scroll.follow_focus = true
	columns.add_child(action_scroll)
	var controls: VBoxContainer = VBoxContainer.new()
	controls.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	action_scroll.add_child(controls)
	_selection = Label.new()
	_selection.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	controls.add_child(_selection)
	_suspects = OptionButton.new()
	_suspects.custom_minimum_size.y = 48
	controls.add_child(_suspects)
	var placement: HBoxContainer = HBoxContainer.new()
	controls.add_child(placement)
	_place = _button(placement, "BOARD_PLACE", place_selected)
	_remove = _button(placement, "BOARD_REMOVE", remove_selected)
	_life = OptionButton.new()
	_life.custom_minimum_size.y = 48
	for label: String in LIFE_LABELS:
		_life.add_item(tr(label))
	_life.item_selected.connect(_change_life)
	controls.add_child(_life)
	var annotation: HBoxContainer = HBoxContainer.new()
	controls.add_child(annotation)
	_note = LineEdit.new()
	_note.placeholder_text = tr("BOARD_NOTE")
	_note.custom_minimum_size.y = 48
	_note.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_note.text_submitted.connect(func(_value: String) -> void: save_note())
	annotation.add_child(_note)
	_save_note = _button(annotation, "BOARD_SAVE_NOTE", save_note)
	var history: HBoxContainer = HBoxContainer.new()
	controls.add_child(history)
	_undo = _button(history, "BOARD_UNDO", undo)
	_redo = _button(history, "BOARD_REDO", redo)
	if _compact:
		var legend: Label = Label.new()
		legend.text = tr("BOARD_LEGEND")
		legend.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		controls.add_child(legend)
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_status)
	select_moment(_moment)


func select_moment(index: int) -> void:
	_moment = index
	_moments.select(index)
	_cell = ""
	var view: Dictionary = _drafts[_moment].view()
	_suspects.clear()
	for id: String in view.suspects:
		var name: String = view.suspects[id]
		_suspects.add_item("%d · %s" % [_suspects.item_count + 1, name] if _compact else name)
		_suspects.set_item_metadata(_suspects.item_count - 1, id)
	_suspects.add_item(tr("BOARD_VICTIM_OPTION") % view.victim.name)
	_suspects.set_item_metadata(_suspects.item_count - 1, view.victim.id)
	_suspects.select(0)
	for child: Node in _grid.get_children():
		_grid.remove_child(child)
		child.queue_free()
	_tiles.clear()
	_grid.columns = view.width + 1
	var by_position: Dictionary[Vector2i, String] = {}
	for id: String in view.cells:
		var cell: Dictionary = view.cells[id]
		by_position[Vector2i(cell.column, cell.row)] = id
	for row: int in range(-1, view.height):
		for column: int in range(-1, view.width):
			var id: String = by_position.get(Vector2i(column, row), "")
			if not id.is_empty():
				var tile: Button = _button(_grid, "", select_cell.bind(id))
				tile.custom_minimum_size = Vector2(64, 54) if _compact else Vector2(110, 64)
				if _compact:
					tile.add_theme_font_size_override("font_size", 13)
				tile.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				tile.toggle_mode = true
				_tiles[id] = tile
			else:
				var header: Label = Label.new()
				header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				if row == -1 and column >= 0:
					header.text = tr("BOARD_COLUMN") % (column + 1)
				elif column == -1 and row >= 0:
					header.text = String.chr(65 + row) if _compact else tr("BOARD_ROW") % (row + 1)
				_grid.add_child(header)
	for edge: Dictionary in view.get("boundaries", []):
		_mark_boundary(edge, view.cells)
	_refresh()
	moment_changed.emit(index)


func _mark_boundary(edge: Dictionary, cells: Dictionary) -> void:
	var origin: Dictionary = cells[edge.from_cell]
	var destination: Dictionary = cells[edge.to_cell]
	var mark: ColorRect = ColorRect.new()
	mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mark.color = Color("#d6d6d6") if edge.kind == "wall" else Color("#e0a653")
	if edge.kind == "door" and not edge.traversal_allowed:
		mark.color = Color("#8f683c")
	_tiles[edge.from_cell].add_child(mark)
	if origin.column != destination.column:
		var on_right: bool = destination.column > origin.column
		mark.anchor_left = 1.0 if on_right else 0.0
		mark.anchor_right = mark.anchor_left
		mark.anchor_bottom = 1.0
		mark.offset_left = -3.0 if on_right else 0.0
		mark.offset_right = 0.0 if on_right else 3.0
	else:
		var on_bottom: bool = destination.row > origin.row
		mark.anchor_top = 1.0 if on_bottom else 0.0
		mark.anchor_bottom = mark.anchor_top
		mark.anchor_right = 1.0
		mark.offset_top = -3.0 if on_bottom else 0.0
		mark.offset_bottom = 0.0 if on_bottom else 3.0


func select_cell(id: String) -> void:
	_cell = id
	_refresh()


func place_selected() -> void:
	if not _cell.is_empty():
		var draft: Draft = _drafts[_moment]
		var id: String = _suspects.get_selected_metadata()
		var code: String = draft.place_victim(_cell) if id == draft.view().victim.id else draft.place(id, _cell)
		_refresh(code)


func remove_selected() -> void:
	if not _cell.is_empty():
		var view: Dictionary = _drafts[_moment].view()
		var suspect: Variant = view.placements.find_key(_cell)
		if view.victim_hypothesis.get("location_cell_id") == _cell:
			_drafts[_moment].remove_victim()
		elif suspect != null:
			_drafts[_moment].remove(suspect)
		_refresh()


func _change_life(index: int) -> void:
	_refresh(_drafts[_moment].set_victim_life_status(LIFE_STATUSES[index]))


func save_note() -> void:
	if not _cell.is_empty():
		_drafts[_moment].annotate(_cell, _note.text)
		_refresh()


func undo() -> void:
	_drafts[_moment].undo()
	_refresh()


func redo() -> void:
	_drafts[_moment].redo()
	_refresh()


func _refresh(error: String = "") -> void:
	var view: Dictionary = _drafts[_moment].view()
	var victim_cell: String = view.victim_hypothesis.get("location_cell_id", "")
	var suspects: Array = view.suspects.keys()
	var occupant: String = ""
	for id: String in _tiles:
		var cell: Dictionary = view.cells[id]
		var suspect: Variant = view.placements.find_key(id)
		var text: String = id
		var detail: String = ""
		if id == victim_cell:
			detail = tr("BOARD_VICTIM_OPTION") % view.victim.name
			text += "\n" + ("V" if _compact else detail)
		elif suspect != null:
			detail = view.suspects[suspect]
			text += "\n" + (str(suspects.find(suspect) + 1) if _compact else detail)
		elif not cell.occupiable:
			detail = tr("BOARD_PASSAGE" if cell.traversable else "BOARD_OBSTACLE")
			text += "\n" + detail
		elif cell.has("room_id"):
			text += "\n" + cell.room_id
		if cell.has("room_id"):
			var room: String = tr("BOARD_ROOM_" + cell.room_id)
			detail = room if detail.is_empty() else room + " · " + detail
		if view.notes.has(id):
			text += " · *" if _compact else "\n" + tr("BOARD_HAS_NOTE")
		if id == _cell:
			occupant = detail
		_tiles[id].text = text
		_tiles[id].tooltip_text = detail
		_tiles[id].set_pressed_no_signal(id == _cell)
	_selection.text = tr("BOARD_PICK_CELL") if _cell.is_empty() else tr("BOARD_CELL") % _cell
	if not occupant.is_empty():
		_selection.text += " · " + occupant
	_note.text = view.notes.get(_cell, "")
	_note.editable = not _cell.is_empty()
	_place.disabled = _cell.is_empty()
	_remove.disabled = _cell.is_empty() or (_cell != victim_cell and not view.placements.values().has(_cell))
	_life.select(LIFE_STATUSES.find(view.victim_hypothesis.get("life_status", "unknown")))
	_save_note.disabled = _cell.is_empty()
	_undo.disabled = not view.can_undo
	_redo.disabled = not view.can_redo
	_status.text = tr("BOARD_COMPLETE" if view.complete else "BOARD_INCOMPLETE")
	if not error.is_empty():
		_status.text += " · " + tr(CELL_LABELS.get(error, "BOARD_INVALID_HYPOTHESIS"))


func _button(parent: Control, key: String, action: Callable) -> Button:
	var button: Button = Button.new()
	button.text = tr(key) if not key.is_empty() else ""
	button.custom_minimum_size.y = 48
	button.pressed.connect(action)
	parent.add_child(button)
	return button
