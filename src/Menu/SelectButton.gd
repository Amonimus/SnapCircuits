class_name SelectButton
extends Button
#region Vars

##Root
@onready var scene: RootScene = get_tree().get_current_scene()

#endregion
#region Overrides

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed():
	if text == "Node":
		scene.ghost.apply_color(Color.RED)
	elif text == "Connector":
		scene.ghost.apply_color(Color.BLUE)

#endregion
