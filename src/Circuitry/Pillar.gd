## Pillars the platform lay on
class_name Pillar
extends Wire
#region Overrides

func _init(_x: int, _y: int) -> void:
	position = Vector3(_x, 0, _y)

func _ready() -> void:
	super()
	apply_blender(scene.settings.models["Pillar"], false)

#endregion
