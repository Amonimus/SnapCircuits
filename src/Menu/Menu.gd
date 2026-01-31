## The overlay menu.
class_name Menu
extends HBoxContainer
#region Vars

signal ComponentSelected

signal ModeSelected

## Root
@onready var scene: RootScene = get_tree().get_current_scene()

var row1: VBoxContainer = Utils.quick_add(self, VBoxContainer)
var row2: VBoxContainer = Utils.quick_add(self, VBoxContainer)

#endregion
#region Overrides

func _ready() -> void:
	build_menu()
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		toggle_menu(event)

#endregion
#region Methods

## Changed manu visibility.
func toggle_menu(event: InputEventKey) -> void:
	if event.key_label == KEY_TAB and event.pressed and event.echo == false:
		visible = !visible

## Sets up the main menu.
func build_menu() -> void:
	Utils.quick_add(row1, NewButton, self, "New")
	Utils.quick_add(row1, ModeButton, self, "Idle")
	Utils.quick_add(row1, ModeButton, self, "Add")
	Utils.quick_add(row1, ModeButton, self, "Remove")
	Utils.quick_add(row1, ExitButton, self, "Exit")
	Utils.quick_add(row2, SelectButton, self, "Platform")
	Utils.quick_add(row2, SelectButton, self, "Power")
	Utils.quick_add(row2, SelectButton, self, "Ground")
	Utils.quick_add(row2, SelectButton, self, "Light")

#endregion
