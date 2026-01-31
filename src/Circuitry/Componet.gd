## A grid piece that can be placed on the grid.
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
	add_pillars()

#endregion
#region Methods

## Gets list of surrounding components.
func neighbours() -> Array[Component]:
	var nodes: Array[Component] = []
	if top:
		nodes.append(top)
	if bottom:
		nodes.append(bottom)
	if south:
		nodes.append(south)
	if north:
		nodes.append(north)
	if west:
		nodes.append(west)
	if east:
		nodes.append(east)
	return nodes

## Adds pillars object
func add_pillars() -> void:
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
	queue_free()

#endregion
