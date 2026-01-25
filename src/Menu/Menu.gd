## The overlay menu.
class_name Menu
extends HBoxContainer
#region Vars

var row1: VBoxContainer = Utils.quick_add(self, VBoxContainer)
var row2: VBoxContainer = Utils.quick_add(self, VBoxContainer)

#endregion
#region Overrides

func _ready() -> void:
	build_menu()

#endregion
#region Methods

func build_menu() -> void:
	Utils.quick_add(row2, SelectButton, "Platform")
	Utils.quick_add(row2, SelectButton, "Power")
	Utils.quick_add(row2, SelectButton, "Ground")
	Utils.quick_add(row2, SelectButton, "Light")
	Utils.quick_add(row1, ExitButton)

#endregion
