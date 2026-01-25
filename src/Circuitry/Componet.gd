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

## Component's center offset.
var anchor: Vector2i:
	get:
		return _get_anchor()
func _get_anchor() -> Vector2i:
	return Vector2i(0, 0)

## Component's supporting pillars.
var pillars: Array[Pillar] = []

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	add_pillars()

#endregion
#region Funcs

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
			var offset: Vector2i = anchor
			var pillar: Pillar = Utils.quick_add(self, Pillar, _x - offset.x, _y - offset.y)
			pillar.from = self
			pillars.append(pillar)

## Adds a 2D graphic onto the object.
func make_decal(image_path: String, offset: Vector3) -> void:
	var v: MeshInstance3D = Utils.quick_add(self, MeshInstance3D)
	var mesh: PlaneMesh = PlaneMesh.new()
	mesh.size = Vector2(0.5, 0.5)
	v.mesh = mesh
	var material: StandardMaterial3D = StandardMaterial3D.new()
	var image: Image = load(image_path).get_image()
	material.albedo_texture = ImageTexture.create_from_image(image)
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material = material
	v.position = offset

## Removes self from the game.
func delete() -> void:
	scene.board.grid.set_at(null, x, y, z)
	scene.board.remove_child(self)
	queue_free()

#endregion
