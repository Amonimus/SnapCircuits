class_name Battery
extends Component
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender("res://obj/Stud2x1.glb")
	make_marker("res://obj/Power.png", Vector3(0, 0.21, -1))

#endregion
#region Funcs

func set_power(is_powered: bool):
	if top:
		top.set_power(is_powered)

#endregion
