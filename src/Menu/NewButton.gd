## Closes the game.
class_name NewButton
extends DropdownButton
#region Overrides

func _button_pressed() -> void:
	scene.create_board(10, 10, 10)

#endregion
