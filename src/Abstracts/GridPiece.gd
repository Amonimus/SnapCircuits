## An object that belongs to the grid
@abstract
class_name GridPiece
extends Object3D
#region Vars

## Object's X
var x: int = 0

## Object's Y
var y: int = 0

## Object's Z
var z: int = 0

## Returns the object above self
var top: GridPiece:
	get:
		return scene.grid.get_at(data.x, data.y, data.z+1)

## Returns the object above self
var bottom:
	get:
		return scene.grid.get_at(data.x, data.y, data.z-1)

## Returns the object above self
var south:
	get:
		return scene.grid.get_at(data.x, data.y+1, data.z)

## Returns the object above self
var north:
	get:
		return scene.grid.get_at(data.x, data.y-1, data.z)

## Returns the object above self
var west:
	get:
		return scene.grid.get_at(data.x-1, data.y, data.z)

## Returns the object above self
var east:
	get:
		return scene.grid.get_at(data.x+1, data.y, data.z)

## Returns object as JSON
var data: Dictionary:
	get:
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
