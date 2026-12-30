extends SceneTree


func _initialize() -> void:
	var forced: bool = OS.get_cmdline_user_args().has("--force-failure")
	var failures: int = 0
	for locale: String in ["es", "en"]:
		TranslationServer.set_locale(locale)
		var expected: String = "Murdokus listo" if locale == "es" else "Murdokus ready"
		if forced and locale == "en":
			expected = "CONTROL_NEGATIVO"
		var actual: String = tr("BOOT_READY")
		if actual != expected:
			printerr("FAIL %s expected=%s actual=%s" % [locale, expected, actual])
			failures += 1
		else:
			print("PASS ", locale)
	quit(1 if failures else 0)
