class_name FloorPiece
extends GridPiece
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender("res://obj/FloorPiece.glb")

func _ready() -> void:
	var light = SpotLight3D.new()
	light.rotation.x = deg_to_rad(-90)
	light.spot_angle = 10
	light.spot_range = 15
	light.light_energy = 1
	light.position = Vector3(0, 10, 0)
	add_child(light)

#endregion
