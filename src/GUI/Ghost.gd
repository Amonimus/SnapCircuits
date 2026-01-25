class_name Ghost
extends Object3D
#region Var

##Current object for cursor
var component: Object

#endregion
#region Overrides

func _ready() -> void:
	change_ghost(Platform, "Platform")

#endregion
#region Funcs

## Switches the ghost to a new component
func change_ghost(component_class: Object, component_name: String) -> void:
	component = component_class

	var ghost_path: String = get_model_path(component_name)
	Utils.free_children(self)
	convert_blender(ghost_path, false)
	apply_transparnecy(0.5)

#endregion
