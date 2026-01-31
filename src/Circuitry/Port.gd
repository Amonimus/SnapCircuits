## A vertical connector piece.
class_name Port
extends Wire
#region Vars

#TODO: Make exclusively power and ground ports

## Object's X coordinate.
var x: int = 0

## Object's Y coordinate.
var y: int = 0

## Object's Z coordinate.
var z: int = 0

#endregion
#region Overrides

func _init(_parent: Electric, _x: int, _y: int) -> void:
	from = _parent

	x = _x
	y = _y
	z = _parent.z

func _ready() -> void:
	super()
	apply_blender(scene.settings.models["Port"])
	position = Vector3(x, 0.2, y)

#endregion
#region Overrides

## Checks if there's nothing above self
func if_nothing_above() -> bool:
	return to == null and z + 1 < scene.board.grid.size.z

#endregion
