extends MarginContainer

const Draft = preload("res://src/application/investigation/board_draft.gd")
const CELL_LABELS: Dictionary = {
	"unknown_suspect": "BOARD_UNKNOWN_SUSPECT", "unknown_cell": "BOARD_UNKNOWN_CELL",
	"unoccupiable_cell": "BOARD_BLOCKED", "duplicate_cell": "BOARD_DUPLICATE_CELL",
	"duplicate_row": "BOARD_DUPLICATE_ROW", "duplicate_column": "BOARD_DUPLICATE_COLUMN",
}

var _drafts: Array[Draft] = []
var _moment: int = 0
var _cell: String = ""
var _moments: OptionButton
var _suspects: OptionButton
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


func _init(drafts: Array[Draft]) -> void:
	_drafts.assign(drafts)


func _ready() -> void:
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 16)
	var layout: VBoxContainer = VBoxContainer.new()
	add_child(layout)
	var title: Label = Label.new()
	title.text = tr("BOARD_TITLE")
	title.add_theme_font_size_override("font_size", 28)
	layout.add_child(title)
	_moments = OptionButton.new()
	_moments.custom_minimum_size.y = 48
	layout.add_child(_moments)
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
	scroll.add_child(_grid)
	var action_scroll: ScrollContainer = ScrollContainer.new()
	action_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	action_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	action_scroll.follow_focus = true
	columns.add_child(action_scroll)
	var controls: VBoxContainer = VBoxContainer.new()
	controls.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	action_scroll.add_child(controls)
	_selection = Label.new()
	controls.add_child(_selection)
	_suspects = OptionButton.new()
	_suspects.custom_minimum_size.y = 48
	controls.add_child(_suspects)
	var placement: HBoxContainer = HBoxContainer.new()
	controls.add_child(placement)
	_place = _button(placement, "BOARD_PLACE", place_selected)
	_remove = _button(placement, "BOARD_REMOVE", remove_selected)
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
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_status)
	select_moment(0)


func select_moment(index: int) -> void:
	_moment = index
	_moments.select(index)
	_cell = ""
	var view: Dictionary = _drafts[_moment].view()
	_suspects.clear()
	for id: String in view.suspects:
		_suspects.add_item(view.suspects[id])
		_suspects.set_item_metadata(_suspects.item_count - 1, id)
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
				tile.custom_minimum_size = Vector2(110, 64)
				tile.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				tile.toggle_mode = true
				_tiles[id] = tile
			else:
				var header: Label = Label.new()
				header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				if row == -1 and column >= 0:
					header.text = tr("BOARD_COLUMN") % (column + 1)
				elif column == -1 and row >= 0:
					header.text = tr("BOARD_ROW") % (row + 1)
				_grid.add_child(header)
	_refresh()


func select_cell(id: String) -> void:
	_cell = id
	_refresh()


func place_selected() -> void:
	if not _cell.is_empty():
		var code: String = _drafts[_moment].place(_suspects.get_selected_metadata(), _cell)
		_refresh(code)


func remove_selected() -> void:
	if not _cell.is_empty():
		var placements: Dictionary = _drafts[_moment].view().placements
		var suspect: Variant = placements.find_key(_cell)
		if suspect != null:
			_drafts[_moment].remove(suspect)
		_refresh()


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
	for id: String in _tiles:
		var cell: Dictionary = view.cells[id]
		var suspect: Variant = view.placements.find_key(id)
		var text: String = id
		if suspect != null:
			text += "\n" + view.suspects[suspect]
		elif not cell.occupiable:
			text += "\n" + tr("BOARD_PASSAGE" if cell.traversable else "BOARD_OBSTACLE")
		if view.notes.has(id):
			text += "\n" + tr("BOARD_HAS_NOTE")
		_tiles[id].text = text
		_tiles[id].set_pressed_no_signal(id == _cell)
	_selection.text = tr("BOARD_PICK_CELL") if _cell.is_empty() else tr("BOARD_CELL") % _cell
	_note.text = view.notes.get(_cell, "")
	_note.editable = not _cell.is_empty()
	_place.disabled = _cell.is_empty()
	_remove.disabled = not view.placements.values().has(_cell)
	_save_note.disabled = _cell.is_empty()
	_undo.disabled = not view.can_undo
	_redo.disabled = not view.can_redo
	_status.text = tr("BOARD_COMPLETE" if view.complete else "BOARD_INCOMPLETE")
	if not error.is_empty():
		_status.text += " · " + tr(CELL_LABELS[error])


func _button(parent: Control, key: String, action: Callable) -> Button:
	var button: Button = Button.new()
	button.text = tr(key) if not key.is_empty() else ""
	button.custom_minimum_size.y = 48
	button.pressed.connect(action)
	parent.add_child(button)
	return button
