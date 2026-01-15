class_name Camera
extends Camera3D
#region Vars
##Root
@onready var scene: RootScene = get_tree().get_current_scene()

## Camera movement speed
var move_speed = 0.2

## Camera rotation speed
var rot_speed = 0.05

## Most click distance from view
var max_distance = 100

#endregion
#region Overrides
func _process(_delta):
	move()

func _input(event):
	if event is InputEventMouse:
		var cursor_piece = detect_mouse_object()
		if event is InputEventMouseMotion:
			camera_rotate(event)
			if cursor_piece:
				highlight_grid(cursor_piece)
			else:
				scene.ghost.visible = false
		elif event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and cursor_piece:
				click_on_collider(cursor_piece)
			elif event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed() and cursor_piece:
				remove_piece(cursor_piece)
			camera_level(event)

#endregion
#region Methods
## Rotate the camera according to the mouse position
func camera_rotate(event: InputEventMouseMotion):
	rotation.y = deg_to_rad(90+(-event.position.x / get_window().size.x)*180)
	rotation.x = deg_to_rad((-event.position.y / get_window().size.y)*90)

## Move the camera up or down on scroll
func camera_level(event: InputEventMouseButton):
	if event.button_index == MOUSE_BUTTON_WHEEL_UP and position.y < 20:
		position.y += 1
	elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and position.y > 1:
		position.y -= 1

## Move the camera with keyboard
func move():
	if Input.is_key_pressed(KEY_W):
		var n = transform.basis.z
		var dir = Vector2(n.x, n.z).normalized()
		position -= Vector3(dir.x, 0, dir.y) * move_speed
	if Input.is_key_pressed(KEY_S):
		var n = transform.basis.z
		var dir = Vector2(n.x, n.z).normalized()
		position += Vector3(dir.x, 0, dir.y) * move_speed
	if Input.is_key_pressed(KEY_A):
		position += -transform.basis.x * move_speed
	if Input.is_key_pressed(KEY_D):
		position += transform.basis.x * move_speed
	if Input.is_key_pressed(KEY_Q):
		rotation.y += 1 * rot_speed
	if Input.is_key_pressed(KEY_E):
		rotation.y += -1 * rot_speed

## Handle 3D mouse detection
func detect_mouse_object():
	var mousePos: Vector2 = get_viewport().get_mouse_position()
	var from: Vector3 = project_ray_origin(mousePos)
	var to: Vector3 = from + project_ray_normal(mousePos) * max_distance
	var space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var ray_query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.new()
	ray_query.from = from
	ray_query.to = to
	var raycast_result: Dictionary = space.intersect_ray(ray_query)
	if !raycast_result.is_empty():
		return raycast_result.collider
	else:
		return null

## Show the selection's ghost on top of an object pointed at
func highlight_grid(body: StaticBody3D):
	var body_parent = body.get_parent()
	if body_parent is FloorPiece:
		move_ghost(body_parent)
	elif body_parent is Port:
		move_ghost(body_parent.parent)

func if_nothing_above(piece: GridPiece) -> bool:
	return piece.top == null and piece.z < scene.grid.size.z

func move_ghost(piece: GridPiece):
	if if_nothing_above(piece):
		scene.ghost.visible = true
		scene.ghost.position = piece.position + Vector3(0, 0.2, 0)

## Handle click event against clickable 3D object
func click_on_collider(body: StaticBody3D):
	var body_parent = body.get_parent()
	if body_parent is FloorPiece:
		add_stud_on_top(body_parent)
	elif body_parent is Port:
		add_stud_on_top(body_parent.parent)

func add_stud_on_top(piece: GridPiece):
	#TODO: Some studs go through Battery, on 0 layer
	if if_nothing_above(piece):
		scene.ghost.visible = false
		var stud: Stud = Stud.new(piece.x, piece.y, piece.z+1)
		scene.add_to_grid(stud)
		stud.connect_neighbours()
		scene.LayoutChanged.emit()

func remove_piece(body: StaticBody3D):
	var body_parent = body.get_parent()
	if body_parent is Component:
		scene.grid.set_at(null, body_parent.x, body_parent.y, body_parent.z)
		scene.remove_child(body_parent)
		body_parent.queue_free()
