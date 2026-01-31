## Game's viewport camera
class_name Camera
extends Camera3D
#region Vars

##Root
@onready var scene: RootScene = get_tree().get_current_scene()

## Camera movement speed.
var move_speed: float = 0.2

## Camera rotation speed.
var rot_speed: float = 0.05

## Maximum click distance from view.
var max_distance: int = 100

## Maximum camera height.
var max_beight: int = 20

## Handles click mode.
enum ClickMode {
	IDLE,
	ADD,
	REMOVE
}
var click_mode: int = ClickMode.IDLE

#endregion
#region Overrides
func _process(_delta):
	move()

func _input(event: InputEvent):
	if event is InputEventMouse:
		var cursor_collider: StaticBody3D = detect_mouse_object()
		camera_motion(event, cursor_collider)
		mouse_action(event, cursor_collider)

#endregion
#region Methods

func camera_motion(event: InputEvent, cursor_collider: StaticBody3D) -> void:
	if event is InputEventMouseMotion:
		camera_rotate(event)
		if cursor_collider:
			highlight_grid(cursor_collider)
		else:
			scene.ghost.visible = false
			scene.ObjectHighlighted.emit(null)

func mouse_action(event: InputEvent, cursor_collider: StaticBody3D) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and cursor_collider:
			if click_mode == ClickMode.ADD:
				click_on_collider(cursor_collider)
			elif click_mode == ClickMode.REMOVE:
				remove_piece(cursor_collider)
		camera_level(event)

## Rotate the camera according to the mouse position
func camera_rotate(event: InputEventMouseMotion) -> void:
	#TODO: There was a setting to lock the cursor
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		rotation.y = deg_to_rad(90+(-event.position.x / get_window().size.x)*180)
		rotation.x = deg_to_rad((-event.position.y / get_window().size.y)*90)
	else:
		rotation.y += deg_to_rad(-event.relative.x*0.1)
		rotation.x += deg_to_rad(-event.relative.y*0.1)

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
func highlight_grid(body: StaticBody3D) -> void:
	var body_parent: Object3D = body.get_parent()
	scene.ObjectHighlighted.emit(body_parent)
	if click_mode == ClickMode.ADD:
		if body_parent is FloorPiece:
			if body_parent.if_nothing_above():
				scene.ghost.visible = true
				scene.ghost.position = body_parent.position + Vector3(0, body_parent.layer_height, 0)
		elif body_parent is Port:
			if body_parent.if_nothing_above():
				scene.ghost.visible = true
				scene.ghost.position = body_parent.global_position
		else:
			scene.ghost.visible = false

## Handle click event against clickable 3D object
func click_on_collider(body: StaticBody3D) -> void:
	var parent_body = body.get_parent()
	if parent_body is FloorPiece:
		if parent_body.if_nothing_above():
			add_component_above(Vector3i(parent_body.x, parent_body.y, parent_body.z+1))
			scene.board.LayoutChanged.emit()
	elif parent_body is Port:
		if parent_body.if_nothing_above():
			var port_parent: Electric = parent_body.from
			var component: Component = add_component_above(
				Vector3i(
					port_parent.x+parent_body.x,
					port_parent.y+parent_body.y,
					parent_body.z+1
				)
			)

			#TODO: Generalize
			parent_body.to = component
			component.ports.append(parent_body)

			scene.board.LayoutChanged.emit()

## Adds new component above theother.
func add_component_above(pos: Vector3i) -> Component:
	var component: Component = scene.ghost.component.new(pos.x, pos.y, pos.z)
	scene.board.add_to_grid(component)
	scene.audio.play_sound("snd_snap")
	scene.ghost.visible = false
	return component

## Delete selection
func remove_piece(cursor_collider: StaticBody3D) -> void:
	var component = cursor_collider.get_parent()
	if component is Component:
		component.delete()
		scene.board.LayoutChanged.emit()
