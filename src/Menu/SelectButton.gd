class_name ModeButton
extends DropdownButton
#region Overrides

func _ready() -> void:
	super()
	menu.ComponentSelected.connect(highlight)

func _button_pressed() -> void:
	if text == "Idle":
		scene.camera.click_mode = Camera.ClickMode.IDLE
	elif text == "Add":
		scene.camera.click_mode = Camera.ClickMode.ADD
	elif text == "Remove":
		scene.camera.click_mode = Camera.ClickMode.REMOVE
	scene.menu.ComponentSelected.emit(self)

#endregion
