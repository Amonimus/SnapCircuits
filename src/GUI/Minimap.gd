## Sets up a minimap that shows current components
class_name Minimap
extends Node2D
#region Vars

## A subnode with the 3D view.
var minimap_3d: Node3D = Utils.quick_add(self, Node3D)

## A list of textures to draw.
var minimap_texture: Array[Dictionary]

## The parent [Board].
var board: Board

#endregion
#region Overrides

func _init(_board: Board) -> void:
	board = _board

func _ready() -> void:
	minimap_3d.position = Vector3(0, 0, -board.grid.size.y)
	board.LayoutChanged.connect(make_minimap)
	board.LayoutChanged.connect(draw_minimap)

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.key_label == KEY_M and event.pressed and event.echo == false:
			visible = !visible
			minimap_3d.visible = !minimap_3d.visible

func _draw() -> void:
	for texture in minimap_texture:
		draw_texture(texture.texture, texture.position)

#endregion
#region Methods

## Fills the 3D map with spheres depending on the component
#TODO: Move to own class
func make_minimap() -> void:
	Utils.free_children(minimap_3d)
	for x in range(board.grid.size.x):
		for y in range(board.grid.size.y):
			for z in range(board.grid.size.z):
				var component = board.grid.get_at(x, y, z)
				if component:
					var sphere: CSGSphere3D = Utils.quick_add(minimap_3d, CSGSphere3D)
					sphere.radius = 0.25
					sphere.position = Vector3(x, z, y)

## Composes sprites into an image.
func draw_minimap():
	minimap_texture.clear()
	var wnd_size: Vector2 = get_window().size
	var minimap_pos: Vector2 = Vector2(wnd_size.x-256, 1)
	var sprite_path = null
	for obj in board.components.get_children():
		if obj is Platform:
			sprite_path = obj.config.components["Platform"].sprite

		if sprite_path:
			var file: CompressedTexture2D = load(sprite_path)
			var image: Image = file.get_image()
			var new_size: Vector2i = image.get_size() * 0.5
			image.resize(new_size.x, new_size.y)
			var texture: ImageTexture = ImageTexture.create_from_image(image)
			var pos: Vector2 = minimap_pos + (Vector2(30, 30) * Vector2(obj.x, obj.y))
			minimap_texture.append({"texture": texture, "position": pos})
	queue_redraw()

#endregion
