class_name Grid
extends Object
#region Vars

var grid: Array = []

var size: Vector3i

#endregion
#region Overrides

func _init(x: int, y: int, z: int) -> void:
	size = Vector3i(x, y, z)
	initialize_grid()

#endregion
#region Funs

## Sets up 3D array
func initialize_grid():
	grid.resize(size.x)
	for x in range(size.x):
		var grid_y: Array = []
		grid_y.resize(size.y)
		for y in range(size.y):
			var grid_z: Array = []
			grid_z.resize(size.z)
			grid_z.fill(null)
			grid_y[y] = grid_z
		grid[x] = grid_y

func set_at(node, x: int, y: int, z: int) -> void:
	print("Add to: ", x, " ", y, " ", z)
	grid[x][y][z] = node

func get_at(x: int, y: int, z: int):
	if x < 0 or x >= grid.size():
		return null
	if y < 0 or y >= grid[x].size():
		return null
	if z < 0 or z >= grid[x][y].size():
		return null
	return grid[x][y][z]

#endregion
