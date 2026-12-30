extends Node

const Suite = preload("res://src/bootstrap/prototype_suite.gd")


func _ready() -> void:
	print(tr("BOOT_READY"))
	var initial: String = ""
	for id: String in Suite.SCREENS:
		if OS.get_cmdline_user_args().has("--" + id):
			initial = id
			break
	var suite: Suite = Suite.new(Suite.PATH, initial, Suite.LEGACY_PATH)
	add_child(suite)
	suite.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
