class_name SelectButton
extends DropdownButton
#region Overrides

func _ready() -> void:
	super()
	menu.ModeSelected.connect(highlight)

func _button_pressed() -> void:
	if text == "Platform":
		scene.ghost.change_ghost(Platform, "Platform")
	elif text == "Power":
		scene.ghost.change_ghost(Power, "Power")
	elif text == "Ground":
		scene.ghost.change_ghost(Ground, "Ground")
	elif text == "Light":
		scene.ghost.change_ghost(Light, "Light")
	scene.menu.ModeSelected.emit(self)

#endregion
