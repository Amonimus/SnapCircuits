## General class for game's object
@abstract
class_name Object3D
extends Node3D
#region Vars

## Root
@onready var scene: RootScene = get_tree().get_current_scene()

## Returns the object's own name.
var classname: String:
	get:
		return get_script().get_global_name()

## Path to its Blender GLB file.
static var model_path: String:
	get = _get_path
static func _get_path() -> String:
	return "res://obj/Platform1x1.glb"

## Vertical offset between Z layers.
var layer_height: float = 0.2

## Transforms position into coordinates.
var coordinates: Vector3i:
	get:
		return Vector3i(int(position.x), int(position.z), int(position.y / layer_height))

#endregion
#region Overrides

func _to_string() -> String:
	return classname

#endregion
#region Funcs

## GetsGLB path from settings
func get_model_path(component_name: String) -> String:
	return scene.settings.components[component_name].path

## Recolors the entire object.
func apply_color(color: Color) -> void:
	var new_material: StandardMaterial3D = _make_material(color)
	for body in get_children():
		if body is StaticBody3D:
			for child in body.get_children():
				if child is MeshInstance3D:
					_override_mesh_material(child, new_material)

## Changes transparncy of the object.
func apply_transparnecy(alpha: float) -> void:
	for body in get_children():
		if body is StaticBody3D:
			for child in body.get_children():
				if child is MeshInstance3D:
					change_mesh_transparency(child, alpha)

## Creates a new material node of specified color.
func _make_material(color: Color) -> StandardMaterial3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.albedo_color = color
	return material

## Gets mesh's albedo color.
func _get_mesh_color(mesh: MeshInstance3D) -> Color:
	var material: StandardMaterial3D = mesh.get_active_material(0)
	return material.albedo_color

## Replaces mesh's material with a new one.
func _override_mesh_material(mesh: MeshInstance3D, material: StandardMaterial3D) -> void:
	mesh.set_surface_override_material(0, material)

## Replaces object's material with a transparent version.
func change_mesh_transparency(mesh: MeshInstance3D, alpha: float) -> void:
	var material: StandardMaterial3D = _make_material(_get_mesh_color(mesh))
	material.albedo_color.a = alpha
	_override_mesh_material(mesh, material)

## Generates a series of StaticBody3D from PackedScene, optionally with a Collider.
func convert_blender(path: String, with_collision: bool = true) -> Array[StaticBody3D]:
	Debugger.debug("Loading blender :", path)
	var results: Array[StaticBody3D] = []
	var blender_collection: Node3D = load(path).instantiate()
	for object in blender_collection.get_children():
		if object is MeshInstance3D:
			var static_body: StaticBody3D = StaticBody3D.new()

			if with_collision:
				# Generate collision mask from mesh.
				var collision_shape: CollisionShape3D = Utils.quick_add(static_body, CollisionShape3D)

				var shape: ConcavePolygonShape3D = object.mesh.create_trimesh_shape()
				collision_shape.shape = shape
				collision_shape.transform = object.transform

			# Instantiated nodes need to be fully detached first.
			object.owner = null
			blender_collection.remove_child(object)

			static_body.add_child(object)
			results.append(static_body)
			add_child(static_body)
	blender_collection.free()
	return results

#endregion
