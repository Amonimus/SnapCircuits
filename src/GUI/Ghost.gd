class_name Ghost
extends Object3D
#region Overrides

func _ready() -> void:
	convert_blender("res://obj/Stud.glb", false)
	apply_transparnecy(0.5)

#endregion
