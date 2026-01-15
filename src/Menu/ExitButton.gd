class_name ExitButton
extends Button

func _ready() -> void:
	text = "Exit"
	pressed.connect(_button_pressed)

func _button_pressed():
	get_tree().quit()
