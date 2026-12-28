extends Control

var camera_mode := "wide"
var graphics := "high"

var start_btn: Button
var settings_btn: Button
var exit_btn: Button
var settings_panel: VBoxContainer
var language_btn: Button
var camera_btn: Button
var graphics_btn: Button
var back_btn: Button

func _ready():
	var bg = ColorRect.new()
	bg.color = Color(0.03, 0.12, 0.06)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var title = Label.new()
	title.text = "CAREER STAR"
	title.add_theme_font_size_override("font_size", 72)
	title.set_anchors_preset(Control.PRESET_CENTER_TOP)
	title.position = Vector2(-250, 80)
	add_child(title)

	var box = VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_CENTER)
	box.position = Vector2(-160, -120)
	box.add_theme_constant_override("separation", 20)
	add_child(box)

	start_btn = _make_button(box, _on_start)
	settings_btn = _make_button(box, _on_settings)
	exit_btn = _make_button(box, _on_exit)

	settings_panel = VBoxContainer.new()
	settings_panel.add_theme_constant_override("separation", 20)
	settings_panel.visible = false
	box.add_child(settings_panel)

	language_btn = _make_button(settings_panel, _on_language)
	camera_btn = _make_button(settings_panel, _on_camera)
	graphics_btn = _make_button(settings_panel, _on_graphics)
	back_btn = _make_button(settings_panel, _on_back)

	_refresh_texts()
	_apply_graphics()

func _make_button(parent: Node, pressed: Callable) -> Button:
	var b = Button.new()
	b.custom_minimum_size = Vector2(340, 68)
	b.add_theme_font_size_override("font_size", 30)
	b.pressed.connect(pressed)
	parent.add_child(b)
	return b

func _refresh_texts():
	start_btn.text = Localization.t("start_game")
	settings_btn.text = Localization.t("settings")
	exit_btn.text = Localization.t("exit")
	language_btn.text = Localization.t("language") + ": " + ("العربية" if Localization.current_language == "ar" else "English")
	camera_btn.text = Localization.t("camera") + ": " + Localization.t("wide_camera" if camera_mode == "wide" else "pro_camera")
	graphics_btn.text = Localization.t("graphics") + ": " + graphics.capitalize()
	back_btn.text = Localization.t("back")

func _on_start():
	start_btn.text = "..."

func _on_settings():
	settings_panel.visible = true
	start_btn.visible = false
	settings_btn.visible = false
	exit_btn.visible = false

func _on_back():
	settings_panel.visible = false
	start_btn.visible = true
	settings_btn.visible = true
	exit_btn.visible = true

func _on_exit():
	get_tree().quit()

func _on_language():
	Localization.set_language("en" if Localization.current_language == "ar" else "ar")
	_refresh_texts()

func _on_camera():
	camera_mode = "pro" if camera_mode == "wide" else "wide"
	_refresh_texts()

func _on_graphics():
	var levels = ["low", "medium", "high", "ultra"]
	graphics = levels[(levels.find(graphics) + 1) % levels.size()]
	_apply_graphics()
	_refresh_texts()

func _apply_graphics():
	var viewport = get_viewport()
	match graphics:
		"low":
			viewport.msaa_3d = Viewport.MSAA_DISABLED
		"medium":
			viewport.msaa_3d = Viewport.MSAA_2X
		"high":
			viewport.msaa_3d = Viewport.MSAA_4X
		"ultra":
			viewport.msaa_3d = Viewport.MSAA_8X
