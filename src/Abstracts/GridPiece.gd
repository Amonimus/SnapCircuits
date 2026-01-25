## An object that belongs to the grid.
@abstract
class_name GridPiece
extends Object3D
#region Vars

## Object's X coordinate.
var x: int = 0

## Object's Y coordinate.
var y: int = 0

## Object's Z coordinate.
var z: int = 0

## Returns the object at Z+1.
var top: GridPiece:
	get:
		return scene.board.grid.get_at(data.x, data.y, data.z+1)

## Returns the object at Z-1.
var bottom: GridPiece:
	get:
		return scene.board.grid.get_at(data.x, data.y, data.z-1)

## Returns the object at Y+1.
var south: GridPiece:
	get:
		return scene.board.grid.get_at(data.x, data.y+1, data.z)

## Returns the object at Y-1.
var north: GridPiece:
	get:
		return scene.board.grid.get_at(data.x, data.y-1, data.z)

## Returns the object at X-1.
var west: GridPiece:
	get:
		return scene.board.grid.get_at(data.x-1, data.y, data.z)

## Returns the object at X+1.
var east: GridPiece:
	get:
		return scene.board.grid.get_at(data.x+1, data.y, data.z)

## Returns the object as JSON.
var data: Dictionary:
	get = _get_data
func _get_data() -> Dictionary:
	return {
		"x": x,
		"y": y,
		"z": z,
	}

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	x = _x
	y = _y
	z = _z
	position = Vector3(x, z * layer_height, y)

#endregion
#region Methods

## Checks if there's nothing above self
func if_nothing_above() -> bool:
	#TODO: This needs to be completely changed to account for multiple ports
	return top == null and z < scene.board.grid.size.z

#endregion
