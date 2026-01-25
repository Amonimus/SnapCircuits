# Closes the game.
class_name ExitButton
extends Button
#region Overrides

func _ready() -> void:
	text = "Exit"
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	get_tree().quit()

#endregion
