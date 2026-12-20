extends GutTest
## Checks for the M0 project setup: display settings and the art palette.

const STYLE_PATH := "res://art/style.json"
const MIN_TEXT_CONTRAST := 4.5


func test_viewport_is_portrait_1080x1920() -> void:
	assert_eq(ProjectSettings.get_setting("display/window/size/viewport_width"), 1080)
	assert_eq(ProjectSettings.get_setting("display/window/size/viewport_height"), 1920)
	assert_eq(ProjectSettings.get_setting("display/window/handheld/orientation"), DisplayServer.SCREEN_PORTRAIT)


func test_main_scene_loads() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var scene := load(path) as PackedScene
	assert_not_null(scene, "Main scene must load: %s" % path)
	var root := scene.instantiate()
	assert_not_null(root)
	root.free()


func test_style_has_all_factions_and_roles() -> void:
	var style := _load_style()
	for faction: String in ["concord", "scrappers", "neutral"]:
		assert_true(style.factions.has(faction), "Missing faction %s" % faction)
		for role: String in ["primary", "secondary", "accent", "dark"]:
			assert_true(Color.html_is_valid(style.factions[faction].get(role, "")),
				"Invalid color %s.%s" % [faction, role])
	for role: String in ["background", "text", "highlight", "damage", "legendary"]:
		assert_true(Color.html_is_valid(style.ui.get(role, "")), "Invalid color ui.%s" % role)


func test_text_contrast_on_background() -> void:
	var style := _load_style()
	var bg := Color.html(style.ui.background)
	for role: String in ["text", "text_dim", "highlight", "damage", "legendary"]:
		var ratio := _contrast(Color.html(style.ui[role]), bg)
		assert_gte(ratio, MIN_TEXT_CONTRAST, "ui.%s contrast %.2f" % [role, ratio])


func _load_style() -> Dictionary:
	var text := FileAccess.get_file_as_string(STYLE_PATH)
	var data: Variant = JSON.parse_string(text)
	assert_true(data is Dictionary, "style.json must be a JSON object")
	return data if data is Dictionary else {}


## WCAG contrast ratio between two colors.
func _contrast(a: Color, b: Color) -> float:
	var la := _luminance(a)
	var lb := _luminance(b)
	return (maxf(la, lb) + 0.05) / (minf(la, lb) + 0.05)


func _luminance(c: Color) -> float:
	return 0.2126 * _channel(c.r) + 0.7152 * _channel(c.g) + 0.0722 * _channel(c.b)


func _channel(v: float) -> float:
	return v / 12.92 if v <= 0.03928 else pow((v + 0.055) / 1.055, 2.4)
