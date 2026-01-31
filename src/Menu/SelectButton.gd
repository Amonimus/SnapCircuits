class_name ModeButton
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
	if text == "Idle":
		scene.camera.click_mode = Camera.ClickMode.IDLE
	elif text == "Add":
		scene.camera.click_mode = Camera.ClickMode.ADD
	elif text == "Remove":
		scene.camera.click_mode = Camera.ClickMode.REMOVE

#endregion
