class_name DropdownButton
extends Button
#region Vars

##Root
@onready var scene: RootScene = get_tree().get_current_scene()

var menu: Menu

var styleboxes: Dictionary = {
	"normal": get_theme_stylebox("normal"),
	"pressed": get_theme_stylebox("pressed"),
	"hover": get_theme_stylebox("hover"),
}

#endregion
#region Overrides

func _init(_menu: Menu, _text: String) -> void:
	text = _text
	menu = _menu

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	pass

func highlight(btn: DropdownButton):
	if btn != self:
		add_theme_stylebox_override("normal", styleboxes["normal"])
		add_theme_stylebox_override("pressed", styleboxes["pressed"])
		add_theme_stylebox_override("hover", styleboxes["hover"])
	else:
		override_theme("normal", Color.KHAKI)
		override_theme("pressed", Color.KHAKI)
		override_theme("hover", Color.DARK_KHAKI)

func override_theme(style_name: String, color: Color):
	var stylebox_theme: StyleBoxFlat = styleboxes[style_name].duplicate()
	stylebox_theme.bg_color = color
	add_theme_stylebox_override(style_name, stylebox_theme)


#endregion
