class_name Menu
extends VBoxContainer

func _ready() -> void:
	var red_button = SelectButton.new()
	red_button.text = "Node"
	add_child(red_button)
	var blue_button = SelectButton.new()
	blue_button.text = "Connector"
	add_child(blue_button)
	var exit_button = ExitButton.new()
	add_child(exit_button)
