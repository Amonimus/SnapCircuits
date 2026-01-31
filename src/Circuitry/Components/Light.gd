## Base 1x3 light component
class_name Light
extends Electric
#region Overrides

## A lightbulb's light parameter.
@onready var omnilight: OmniLight3D = Utils.quick_add(self, OmniLight3D)

#endregion
#region Overrides

func _ready() -> void:
	apply_blender(get_model_path("Light"))
	apply_color(Color(scene.settings.components["Light"].base_color))
	add_port(0, 1)
	add_port(0, -1)
	var bodies: Array[StaticBody3D] = apply_blender(scene.settings.models["Lightbulb"])
	for body in bodies:
		body.position.z = 0
	setup_light()
	activate()

func _get_size() -> Vector2i:
	return Vector2i(1, 3)

static func get_offset() -> Vector2i:
	return Vector2i(0, -2)

static func get_anchor() -> Vector2i:
	return Vector2i(0, 1)

func power_propagate(_power_v, _ground_v) -> void:
	super(_power_v, _ground_v)
	activate()

#endregion
#region Methods

## Adds default parameters to the light.
func setup_light() -> void:
	omnilight.position.y = 1
	omnilight.light_color = Color.YELLOW
	omnilight.omni_range = 2

## React if voltage is provided.
func activate() -> void:
	if power_v > 0 and ground_v > 0:
		omnilight.light_energy = power_v
		omnilight.visible = true
	else:
		omnilight.visible = false

#endregion
