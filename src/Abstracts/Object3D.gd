## General class for game's objects.
@abstract
class_name Object3D
extends Node3D
#region Vars

## Returns the object's own class name.
var classname: String:
	#TODO: Come up with a way to make it static
	get:
		return get_script().get_global_name()

## The root node.
@onready var scene: RootScene = get_tree().get_current_scene()

## Object's configuration JSON.
#TODO: A file is going to be loaded for every object instead of once?
static var config: Dictionary = preload("res://cfg/settings.json").data

## Vertical offset between Z layers.
var layer_height: float = 0.2

## Transforms position into coordinates.
var coordinates: Vector3i:
	get:
		return Vector3i(int(position.x), int(position.z), int(position.y / layer_height))

## A list of object's meshes.
var meshes: Array[MeshInstance3D]

## Component's centering offset.
#TODO: Making these as variables with getters didn't work due to a Godot bug.
static func get_anchor() -> Vector2i:
	return Vector2i(0, 0)

## Component's model offset.
static func get_offset() -> Vector2i:
	return Vector2i(0, 0)

## A node to temporary save the 3D outline.
@onready var highlights: Node3D = Utils.quick_add(self, Node3D)

#endregion
#region Overrides

func _ready() -> void:
	scene.ObjectHighlighted.connect(_on_something_highlighted)

func _to_string() -> String:
	return classname

func _on_something_highlighted(piece: Object3D) -> void:
	if piece == self:
		apply_highlight()
	else:
		remove_highlight()

#endregion
#region Methods

## Loads and adds meshes based on GLB file.
func apply_blender(path: String, with_collision: bool = true) -> Array[StaticBody3D]:
	var bodies: Array[StaticBody3D] = convert_blender(path, with_collision)
	apply_model(bodies)
	return bodies

## Recolors the entire object.
func apply_color(color: Color) -> void:
	var new_material: StandardMaterial3D = MeshUtils.create_material(color)
	for mesh in meshes:
		MeshUtils.override_mesh_material(mesh, new_material)

## Adds [StaticBody] from an array to the object.
func apply_model(bodies: Array[StaticBody3D]):
	for body in bodies:
		add_child(body)

## Creates a 3D outline.
func apply_highlight() -> void:
	remove_highlight()
	var color: Color = Color(1, 1, 0, 0.5)
	var new_material: StandardMaterial3D = MeshUtils.create_material(color)
	for mesh in meshes:
		var highlight_mesh: MeshInstance3D = mesh.duplicate()
		highlight_mesh.scale = highlight_mesh.scale * 1.1
		MeshUtils.override_mesh_material(highlight_mesh, new_material)
		highlights.add_child(highlight_mesh)

## Changes transparncy of the object.
func apply_transparnecy(alpha: float) -> void:
	for mesh in meshes:
		MeshUtils.change_mesh_transparency(mesh, alpha)

## Gets GLB path from the settings.
#TODO: Make a Component method
func get_model_path(component_name: String) -> String:
	return config.components[component_name].model_path

## Generates a series of [StaticBody3D] from [PackedScene], optionally with [CollisionShape3D].
func convert_blender(path: String, with_collision: bool = true) -> Array[StaticBody3D]:
	Debugger.debug("Loading blender: ", path)
	var bodies: Array[StaticBody3D] = []
	#TODO: Loading models on repeat it bad, just make a library instead
	var blender_collection: Node3D = scene.library.load_resource(path).duplicate(true)
	for mesh in blender_collection.get_children():
		if mesh is MeshInstance3D:
			meshes.append(mesh)
			var static_body: StaticBody3D = StaticBody3D.new()
			static_body.position.x = -get_offset().x-get_anchor().x
			static_body.position.z = -get_offset().y-get_anchor().y

			if with_collision:
				MeshUtils.create_collision(mesh, static_body)

			# Instantiated nodes need to be fully detached first.
			mesh.owner = null
			blender_collection.remove_child(mesh)
			static_body.add_child(mesh)

			bodies.append(static_body)

	blender_collection.free()

	return bodies

## Removes the 3D outline.
func remove_highlight() -> void:
	Utils.free_children(highlights)

#endregion
