## The overlay menu.
class_name Menu
extends HBoxContainer
#region Vars

## Root
@onready var scene: RootScene = get_tree().get_current_scene()

var row1: VBoxContainer = Utils.quick_add(self, VBoxContainer)
var row2: VBoxContainer = Utils.quick_add(self, VBoxContainer)

var minimap_texture: Array

#endregion
#region Overrides

func _ready() -> void:
	build_menu()
	scene.board.LayoutChanged.connect(draw_minimap)

func _draw() -> void:
	for texture in minimap_texture:
		draw_texture(texture.texture, texture.position)

#endregion
#region Methods

## Sets up the main menu.
func build_menu() -> void:
	Utils.quick_add(row1, ModeButton, "Idle")
	Utils.quick_add(row1, ModeButton, "Add")
	Utils.quick_add(row1, ModeButton, "Remove")
	Utils.quick_add(row1, ExitButton)
	Utils.quick_add(row2, SelectButton, "Platform")
	Utils.quick_add(row2, SelectButton, "Power")
	Utils.quick_add(row2, SelectButton, "Ground")
	Utils.quick_add(row2, SelectButton, "Light")

## Composes sprites into an image.
func draw_minimap():
	var wnd_size: Vector2 = get_window().size
	var minimap: Vector2 = Vector2(wnd_size.x-256, 1)
	for obj in scene.board.components.get_children():
		if obj is Platform:
			var file: CompressedTexture2D = load("res://obj/Stud_icon.png")
			var image: Image = file.get_image()
			var new_size: Vector2i = image.get_size() * 0.5
			image.resize(new_size.x, new_size.y)
			var texture: ImageTexture = ImageTexture.create_from_image(image)
			var pos: Vector2 = minimap+(Vector2(30,30)*Vector2(obj.x,obj.y))
			minimap_texture.append({"texture": texture, "position": pos})
	queue_redraw()

#endregion
