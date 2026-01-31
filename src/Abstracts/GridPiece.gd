## An [Object3D] that belongs to the [Grid].
@abstract
class_name GridPiece
extends Object3D
#region Vars

## The object's X coordinate.
var x: int = 0

## The object's Y coordinate.
var y: int = 0

## The object's Z coordinate.
var z: int = 0

## Returns the object as JSON.
var data: Dictionary:
	get = _get_data
func _get_data() -> Dictionary:
	return {
		"name": classname,
		"x": x,
		"y": y,
		"z": z,
	}

## Returns the [GridPiece] at [member z]+1 position.
var top: GridPiece:
	get:
		return scene.board.grid.get_at(x, y, z+1)

## Returns the [GridPiece] at [member z]-1 position.
var bottom: GridPiece:
	get:
		return scene.board.grid.get_at(x, y, z-1)

## Returns the [GridPiece] at [member y]+1 position.
var south: GridPiece:
	get:
		return scene.board.grid.get_at(x, y+1, z)

## Returns the [GridPiece] at [member y]-1 position.
var north: GridPiece:
	get:
		return scene.board.grid.get_at(x, y-1, z)

## Returns the [GridPiece] at [member x]-1 position.
var west: GridPiece:
	get:
		return scene.board.grid.get_at(x-1, y, z)

## Returns the [GridPiece] at [member x]+1 position.
var east: GridPiece:
	get:
		return scene.board.grid.get_at(x+1, y, z)

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	x = _x
	y = _y
	z = _z
	position = Vector3(x, z * layer_height, y)

#endregion
#region Methods

## Checks if there's no [GridPiece] above self and self's [member z] is not at the ceiling.
func if_nothing_above() -> bool:
	#TODO: This needs to be completely changed to account for multiple ports
	return top == null and z < scene.board.grid.size.z

#endregion
