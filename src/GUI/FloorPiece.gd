## A piece that is the floor
class_name FloorPiece
extends GridPiece
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)

func _ready() -> void:
	super()
	apply_blender(scene.settings.models["FloorPiece"])
	add_light()

#endregion
#region Methods

## Creates a light abobe self
func add_light():
	var light: SpotLight3D = Utils.quick_add(self, SpotLight3D)
	light.rotation.x = deg_to_rad(-90)
	light.spot_angle = 2.5
	light.spot_range = 25
	light.light_energy = 5
	light.position = Vector3(0, 15, 0)

#endregion
