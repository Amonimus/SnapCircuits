@abstract
class_name Object3D
extends Node3D
#region Vars

## Root
@onready var scene: RootScene = get_tree().get_current_scene()

## Vertical offset between Z layers
var layer_height: float = 0.2

## Transforms position from coordinates
var coordinates: Vector3i:
	get:
		return Vector3i(int(position.x), int(position.z), int(position.y / layer_height))

## Returns object's own name.
var classname: String:
	get:
		return get_script().get_global_name()

#endregion
#region Funcs

## Recolors the entire object
func apply_color(color: Color) -> void:
	var new_material: StandardMaterial3D = make_material(color)
	for body in get_children():
		if body is StaticBody3D:
			for child in body.get_children():
				if child is MeshInstance3D:
					override_mesh_material(child, new_material)

## Changes transparncy of an object
func apply_transparnecy(alpha: float) -> void:
	for body in get_children():
		if body is StaticBody3D:
			for child in body.get_children():
				if child is MeshInstance3D:
					change_mesh_transparency(child, alpha)

## Creates new material object
func make_material(color: Color) -> StandardMaterial3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.albedo_color = color
	return material

## Gets mesh's albedo color
func get_mesh_color(mesh: MeshInstance3D) -> Color:
	var material: StandardMaterial3D = mesh.get_active_material(0)
	return material.albedo_color

## Replaces object's material
func change_mesh_transparency(mesh: MeshInstance3D, alpha: float) -> void:
	var material = make_material(get_mesh_color(mesh))
	material.albedo_color.a = alpha
	override_mesh_material(mesh, material)

## Replaces mesh's material with a new one
func override_mesh_material(mesh: MeshInstance3D, material: StandardMaterial3D) -> void:
	mesh.set_surface_override_material(0, material)

## Generates a series of StaticBody3D from PackedScene, optionally with Collider
func convert_blender(path: String, with_collision: bool = true) -> void:
	var blender_collection: Node3D = load(path).instantiate()
	for object in blender_collection.get_children():
		if object is MeshInstance3D:
			var static_body: StaticBody3D = StaticBody3D.new()

			if with_collision:
				var collision_shape: CollisionShape3D = CollisionShape3D.new()
				var shape: ConcavePolygonShape3D = object.mesh.create_trimesh_shape()
				collision_shape.shape = shape
				collision_shape.transform = object.transform
				static_body.add_child(collision_shape)

			object.owner = null
			blender_collection.remove_child(object)

			static_body.add_child(object)
			add_child(static_body)
	blender_collection.free()

#endregion
