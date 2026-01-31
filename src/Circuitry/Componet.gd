## A 3D [GridPiece] that specifically works with the [Grid].
@abstract
class_name Component
extends GridPiece
#region Vars

## Component's base dimensions.
var size: Vector2i:
	get:
		return _get_size()
func _get_size() -> Vector2i:
	return Vector2i(1, 1)

## Component's supporting pillars.
var pillars: Array[Pillar] = []

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	Debugger.debug("Creating component "+classname+" at: ", str(data))
	super(_x, _y, _z)
	_add_pillars()

#endregion
#region Methods

## Adds pillars object
func _add_pillars() -> void:
	for _x in range(size.x):
		for _y in range(size.y):
			var pillar: Pillar = Utils.quick_add(self, Pillar, _x-get_anchor().x, _y-get_anchor().y)
			pillar.from = self
			pillars.append(pillar)

## Removes self from the game.
func delete() -> void:
	#TODO: Also clear connections
	for _x in range(size.x):
		for _y in range(size.y):
			scene.board.grid.set_at(null, x+_x, y+_y, z)

	scene.board.components.remove_child(self)
	for mesh in meshes:
		MeshUtils.override_mesh_material(mesh, null)

	queue_free()
	scene.board.LayoutChanged.emit()

#endregion
