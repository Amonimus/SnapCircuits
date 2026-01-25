## Game's viewport camera
class_name Camera
extends Camera3D
#region Vars

##Root
@onready var scene: RootScene = get_tree().get_current_scene()

## Camera movement speed
var move_speed: float = 0.2

## Camera rotation speed
var rot_speed: float = 0.05

## Maximum click distance from view
var max_distance: int = 100

## Maximum camera height
var max_beight: int = 20

#endregion
#region Overrides
func _process(_delta):
	move()

func _input(event: InputEvent):
	if event is InputEventMouse:
		var cursor_piece: StaticBody3D = detect_mouse_object()
		camera_motion(event, cursor_piece)
		mouse_action(event, cursor_piece)

#endregion
#region Methods

func camera_motion(event: InputEvent, cursor_piece: StaticBody3D) -> void:
	if event is InputEventMouseMotion:
		camera_rotate(event)
		if cursor_piece:
			highlight_grid(cursor_piece)
		else:
			scene.ghost.visible = false

func mouse_action(event: InputEvent, cursor_piece: StaticBody3D) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and cursor_piece:
			click_on_collider(cursor_piece)
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed() and cursor_piece:
			remove_piece(cursor_piece)
		camera_level(event)

## Rotate the camera according to the mouse position
func camera_rotate(event: InputEventMouseMotion) -> void:
	#TODO: There was a setting to lock the cursor
	rotation.y = deg_to_rad(90+(-event.position.x / get_window().size.x)*180)
	rotation.x = deg_to_rad((-event.position.y / get_window().size.y)*90)

## Move the camera up or down on scroll
func camera_level(event: InputEventMouseButton) -> void:
	if event.button_index == MOUSE_BUTTON_WHEEL_UP and position.y < max_beight:
		position.y += 1
	elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and position.y > 0:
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
func detect_mouse_object() -> StaticBody3D:
	var mousePos: Vector2 = get_viewport().get_mouse_position()
	var from: Vector3 = project_ray_origin(mousePos)
	var to: Vector3 = from + project_ray_normal(mousePos) * max_distance
	var space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var ray_query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.new()
	ray_query.from = from
	ray_query.to = to
	var raycast_result: Dictionary = space.intersect_ray(ray_query)
	if not raycast_result.is_empty():
		return raycast_result.collider
	else:
		return null

## Show the selection's ghost on top of an object pointed at
func highlight_grid(body: StaticBody3D):
	var body_parent = body.get_parent()
	if body_parent is FloorPiece:
		scene.ghost.visible = true
		scene.ghost.position = body_parent.position + Vector3(0, body_parent.layer_height, 0)
	elif body_parent is Port:
		scene.ghost.visible = true
		scene.ghost.position = body_parent.global_position
	else:
		scene.ghost.visible = false

## Handle click event against clickable 3D object
func click_on_collider(body: StaticBody3D) -> void:
	var body_parent = body.get_parent()
	if body_parent is FloorPiece:
		if body_parent.if_nothing_above():
			var component: Component = scene.ghost.component.new(
				body_parent.x, body_parent.y, body_parent.z+1
			)
			scene.board.add_to_grid(component)
			scene.audio.play_sound("snd_snap")
			scene.ghost.visible = false

			scene.board.LayoutChanged.emit()
	elif body_parent is Port:
		if body_parent.if_nothing_above():
			var component: Component = scene.ghost.component.new(
				body_parent.from.x+body_parent.x,
				body_parent.from.y+body_parent.y,
				body_parent.from.z+body_parent.z+1
			)
			scene.board.add_to_grid(component)
			scene.audio.play_sound("snd_snap")
			scene.ghost.visible = false

			body_parent.to = component
			component.ports.append(body_parent)

			scene.board.LayoutChanged.emit()


## Delete selection
func remove_piece(body: StaticBody3D) -> void:
	var body_parent = body.get_parent()
	if body_parent is Component:
		body_parent.delete()
		scene.board.LayoutChanged.emit()
