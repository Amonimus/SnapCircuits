## Base 1x3 light component
class_name Light
extends Electric
#region Overrides

@onready var omnilight: OmniLight3D = Utils.quick_add(self, OmniLight3D)

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender(model_path)
	apply_color(Color.RED)
	add_port(Vector2i(0, -2))
	var results: Array[StaticBody3D] = convert_blender("res://obj/Lightbulb.glb")
	for result in results:
		result.position.z = -1

func _ready() -> void:
	omnilight.position.z = -1
	omnilight.position.y = 1
	omnilight.light_color = Color.YELLOW
	omnilight.omni_range = 2
	omnilight.light_energy = 2
	activate()

func _get_size() -> Vector2i:
	return Vector2i(1, 3)

func _get_anchor() -> Vector2i:
	#TODO: For platforms not a good solution
	return Vector2i(0, 2)

static func _get_path() -> String:
	return "res://obj/Platform1x3.glb"

#endregion
#region Funcs

func set_power(_power_v: float) -> void:
	super(_power_v)
	activate()

func set_ground(_ground_v: float) -> void:
	super(_ground_v)
	activate()

## If Voltage is provided
func activate() -> void:
	if power_v > 0 and ground_v > 0:
		omnilight.light_energy = power_v
		omnilight.visible = true
	else:
		omnilight.visible = false

#endregion
