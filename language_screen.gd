extends Node2D
## Idioma: tela no estilo da antiga de Configurações (usuário 28/12). O atual fica aceso; escolher muda na
## hora. Mouse/toque, ou setas + Enter/controle; setinha ou Esc volta ao título.

const GOLD  := Color(0.9, 0.75, 0.3)
const DIM   := Color(0.65, 0.55, 0.38)
const LANGUAGES := [["ENGLISH", false], ["PORTUGUÊS", true]]

var _btns: Array[Button] = []

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	Sfx.play_music("music_menu")
	var bg := ColorRect.new()
	bg.color = Color(0.05, 0.03, 0.01)
	add_child(bg)
	Styles.fit_menu(self, bg)
	var title := Label.new()
	title.text = "LANGUAGE"
	title.position = Vector2(0, 28)
	title.size = Vector2(1280, 0)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 40)
	title.add_theme_color_override("font_color", GOLD)
	add_child(title)
	add_child(Styles.back_button(_go_back))
	for i in LANGUAGES.size():
		var b := Button.new()
		b.text = LANGUAGES[i][0]
		b.position = Vector2(460, 270 + i * 90)
		b.size = Vector2(360, 70)
		b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		b.add_theme_font_size_override("font_size", 24)
		b.add_theme_stylebox_override("focus", Styles.bordered(Color.TRANSPARENT, Color.WHITE, 6, 2))
		b.pressed.connect(_pick.bind(LANGUAGES[i][1]))
		add_child(b)
		_btns.append(b)
	for side in [SIDE_TOP, SIDE_BOTTOM]:   ## sem pai Control o Godot não acha o vizinho sozinho
		_btns[0].set_focus_neighbor(side, _btns[0].get_path_to(_btns[1]))
		_btns[1].set_focus_neighbor(side, _btns[1].get_path_to(_btns[0]))
	_paint()

func _pick(pt: bool) -> void:
	Lang.set_pt(pt)
	_paint()

func _paint() -> void:
	for i in _btns.size():
		var on: bool = LANGUAGES[i][1] == Lang.is_pt()
		for state in ["normal", "hover", "pressed"]:
			var fill := Color(0.3, 0.21, 0.07) if on else Color(0.12, 0.08, 0.04)
			_btns[i].add_theme_stylebox_override(state, Styles.bordered(
				fill.lightened(0.08) if state == "hover" else fill, GOLD if on else Color(0.4, 0.3, 0.1), 6, 2))
		for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
			_btns[i].add_theme_color_override(c, GOLD if on else DIM)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") or (event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_BACK):
		get_viewport().set_input_as_handled()
		_go_back()
	elif get_viewport().gui_get_focus_owner() == null and (event.is_action_pressed("ui_up") or event.is_action_pressed("ui_down")):
		get_viewport().set_input_as_handled()
		_btns[int(Lang.is_pt())].grab_focus()

func _go_back() -> void:
	get_tree().change_scene_to_file("res://title_screen.tscn")
