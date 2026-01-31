## Closes the game.
class_name ExitButton
extends DropdownButton
#region Overrides

func _button_pressed() -> void:
	get_tree().quit()

#endregion
