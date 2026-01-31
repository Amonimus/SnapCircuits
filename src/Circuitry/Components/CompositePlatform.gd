## A component with a variable size
class_name CompositePlatform
extends Electric
#region Vars

## Sets up component's size so it can be picked up by an overwrittenmethod
var _sizes: Vector2i

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int, width: int, height: int) -> void:
	super(_x, _y, _z)
	_sizes = Vector2i(width, height)

func _ready() -> void:
	super()
	_build_platform()
	_add_ports()

func _get_size() -> Vector2i:
	return _sizes

#endregion
#region Methods

## Duplicates the piece 3 more times and rotates them.
func _build_platform() -> void:
	var top_left: Array[StaticBody3D] = convert_blender("res://obj/PlatformCorner.glb")
	_add_part(top_left, 0, x, y)
	_add_part(top_left, 90, x, size.y - 1)
	_add_part(top_left, 180, size.x - 1, size.y - 1)
	_add_part(top_left, 270, size.x - 1, y)

	var base_left: Array[StaticBody3D] = convert_blender("res://obj/PlatformEdge.glb")
	for _y in range(size.y-1):
		_add_part(base_left, 0, x, _y)
		_add_part(base_left, 180, size.x-1, _y+1)
	for _x in range(size.x-1):
		_add_part(base_left, 90, _x, size.y-1)
		_add_part(base_left, 270, _x+1, y)

	var center_base: Array[StaticBody3D] = convert_blender("res://obj/PlatformCenter.glb")
	for _x in range(size.x-1):
		for _y in range(size.y-1):
			_add_part(center_base, 0, _x+0.5, _y+0.5)

## Appends a platform piece.
func _add_part(base_bodies: Array[StaticBody3D], angle: int, _x: float, _y: float) -> void:
	for base_body in base_bodies:
		var new_body: StaticBody3D = base_body.duplicate()
		new_body.rotate_y(deg_to_rad(angle))
		new_body.position = Vector3(_x, z, _y)
		add_child(new_body)

## Appends [Port] across the surface.
func _add_ports() -> void:
	for _x in range(size.x):
		for _y in range(size.y):
			add_port(_x, _y)

#endregion
