class_name Component
extends GridPiece
#region Vars

## A list of object'sports
var ports: Array[Port] = []

var power_processed: bool

var ground_processed: bool

## If is powered
var powered: bool

## If is grounded
var grounded: bool

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	position = Vector3(x, z * layer_height, y)
	add_port()

#endregion
#region Funcs

## Creates a new Port
func add_port():
	var port = Port.new(self)
	add_child(port)
	ports.append(port)

## Activates the component
func set_power(is_powered: bool):
	if is_powered and not powered:
		powered = true
	elif not is_powered and powered:
		powered = false
	for port in ports:
		if powered and grounded:
			port.set_power(true)
		else:
			port.set_power(false)
	power_processed = true
	for node in neighbours():
		if not node.power_processed:
			node.set_power(is_powered)

## Activates the component
func set_ground(is_grounded: bool):
	if is_grounded and not grounded:
		grounded = true
	elif not is_grounded and grounded:
		grounded = false
	for port in ports:
		if powered and grounded:
			port.set_power(true)
		else:
			port.set_power(false)
	ground_processed = true
	for node in neighbours():
		if not node.ground_processed:
			node.set_ground(is_grounded)

## Gets list of surrounding components
func neighbours():
	var nodes: Array = []
	if top:
		nodes.append(top)
	if bottom:
		nodes.append(bottom)
	if south:
		nodes.append(south)
	if north:
		nodes.append(north)
	if west:
		nodes.append(west)
	if east:
		nodes.append(east)
	return nodes

func make_marker(path: String, offset: Vector3):
	var v: MeshInstance3D = MeshInstance3D.new()
	add_child(v)
	var mesh: PlaneMesh = PlaneMesh.new()
	mesh.size = Vector2(0.5, 0.5)
	v.mesh = mesh
	var material: StandardMaterial3D = StandardMaterial3D.new()
	var image: Image = load(path).get_image()
	material.albedo_texture = ImageTexture.create_from_image(image)
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material = material
	v.position = offset

#endregion
