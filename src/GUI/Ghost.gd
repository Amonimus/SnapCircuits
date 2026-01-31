class_name Ghost
extends Object3D
#region Var

##Current object for cursor
var component: GDScript

#endregion
#region Overrides

func _ready() -> void:
	change_ghost(Platform, "Platform")

#endregion
#region Methods

## Switches the ghost to a new component
func change_ghost(component_class: GDScript, component_name: String) -> void:
	component = component_class
	Utils.free_children(self)
	meshes.clear()
	var model_path: String = get_model_path(component_name)
	var results = apply_blender(model_path, false)
	for result in results:
		result.position.x = -component_class.get_offset().x-component_class.get_anchor().x
		result.position.z = -component_class.get_offset().y-component_class.get_anchor().y
	apply_transparnecy(0.5)

#endregion
