## A vertical connector piece.
class_name Port
extends Wire
#region Vars

## Object's X coordinate.
var x: int = 0

## Object's Y coordinate.
var y: int = 0

## Object's Z coordinate.
var z: int = 0

#endregion
#region Overrides

func _init(_parent: Electric, _position: Vector2i) -> void:
	from = _parent

	x = _position.x
	y = _position.y
	z = _parent.z

	convert_blender(model_path)
	position = Vector3(x, 0.2, y)

static func _get_path() -> String:
	return "res://obj/Port.glb"

#endregion
#region Overrides

## Checks if there's nothing above self
func if_nothing_above() -> bool:
	return to == null and z < scene.board.grid.size.z

#endregion
