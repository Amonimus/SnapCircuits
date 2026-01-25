class_name SelectButton
extends Button
#region Vars

##Root
@onready var scene: RootScene = get_tree().get_current_scene()

#endregion
#region Overrides

func _init(_text: String) -> void:
	text = _text

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	if text == "Platform":
		scene.ghost.change_ghost(Platform, "Platform")
	elif text == "Power":
		scene.ghost.change_ghost(Power, "Power")
	elif text == "Ground":
		scene.ghost.change_ghost(Ground, "Ground")
	elif text == "Light":
		scene.ghost.change_ghost(Light, "Light")

#endregion
