## A piece that is the floor
class_name FloorPiece
extends GridPiece
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender(model_path)

func _ready() -> void:
	add_light()

static func _get_path() -> String:
	return "res://obj/FloorPiece.glb"

#endregion
#region Funcs

## Creates a light abobe self
func add_light():
	var light: SpotLight3D = Utils.quick_add(self, SpotLight3D)
	light.rotation.x = deg_to_rad(-90)
	light.spot_angle = 10
	light.spot_range = 15
	light.light_energy = 1
	light.position = Vector3(0, 10, 0)

#endregion
