## Pillars the platform lay on
class_name Pillar
extends Wire
#region Overrides

func _init(_x: int, _y: int) -> void:
	position = Vector3(_x, 0, _y)
	convert_blender(model_path, false)

static func _get_path() -> String:
	return "res://obj/Pillar.glb"

#endregion
