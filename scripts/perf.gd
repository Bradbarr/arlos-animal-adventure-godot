class_name Perf
## Smoothness for weak tablets (Fire, budget Android). "Light" draws the game at its small native size
## and scales it up, so the full-screen colour shader touches ~60x fewer pixels. Auto-on for mobile browsers.

static func is_mobile() -> bool:
	if OS.has_feature("web_android") or OS.has_feature("web_ios") or OS.has_feature("mobile"): return true
	if OS.has_feature("web"):
		var ua := str(JavaScriptBridge.eval("navigator.userAgent + (navigator.maxTouchPoints > 1 ? ' touch' : '')", true))
		return ua.contains("Android") or ua.contains("Silk") or ua.contains("iPhone") or ua.contains("iPad") or ua.contains("Mobile") or ua.contains("touch")
	return false

static func light() -> bool:
	if OS.get_environment("ARLO_LIGHT") != "": return true
	var v = Data.save.get("light", null)
	return is_mobile() if v == null else bool(v)

static func apply() -> void:
	var w: Window = (Engine.get_main_loop() as SceneTree).root
	w.content_scale_mode = Window.CONTENT_SCALE_MODE_VIEWPORT if light() else Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	Engine.max_fps = 60

static func toggle() -> void:
	Data.save.light = not light()
	apply()
