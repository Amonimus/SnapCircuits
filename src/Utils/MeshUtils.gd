## Helper class to handle Blender's GLB files.
class_name MeshUtils
#region Methods

## Replaces mash's materia's transparency.
static func change_mesh_transparency(mesh: MeshInstance3D, alpha: float) -> void:
	var mesh_color: Color = get_mesh_color(mesh)
	var material: StandardMaterial3D = create_material(mesh_color)
	material.albedo_color.a = alpha
	override_mesh_material(mesh, material)

## Generate collision mask from mesh.
static func create_collision(mesh: MeshInstance3D, static_body: StaticBody3D):
	var collision_shape: CollisionShape3D = Utils.quick_add(static_body, CollisionShape3D)
	var shape: ConcavePolygonShape3D = mesh.mesh.create_trimesh_shape()
	collision_shape.shape = shape
	collision_shape.transform = mesh.transform

## Creates a 2D graphic object.
static func create_decal(image_path: String, _offset: Vector3) -> MeshInstance3D:
	var decal: MeshInstance3D = MeshInstance3D.new()
	var mesh: PlaneMesh = PlaneMesh.new()
	mesh.size = Vector2(0.5, 0.5)
	decal.mesh = mesh
	var material: StandardMaterial3D = StandardMaterial3D.new()
	var image: Image = load(image_path).get_image()
	material.albedo_texture = ImageTexture.create_from_image(image)
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material = material
	decal.position = _offset
	return decal

## Creates a new material of specified color.
static func create_material(color: Color) -> StandardMaterial3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.albedo_color = color
	return material

## Gets mesh's albedo color.
static func get_mesh_color(mesh: MeshInstance3D) -> Color:
	var material: StandardMaterial3D = mesh.get_active_material(0)
	return material.albedo_color

## Replaces mesh's material with a new one.
static func override_mesh_material(mesh: MeshInstance3D, material: StandardMaterial3D) -> void:
	mesh.set_surface_override_material(0, material)

#endregion
