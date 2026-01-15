class_name Ground
extends Component
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender("res://obj/Stud2x1.glb")
	make_marker("res://obj/Ground.png", Vector3(0, 0.21, -1))

#endregion
#region Funcs

func set_ground(is_grounded: bool):
	if top:
		top.set_ground(is_grounded)

#endregion
