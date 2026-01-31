## Game's root
class_name RootScene
extends Node3D
#region Vars

## Parameters
var settings: Dictionary = preload("res://cfg/settings.json").data

## Resource library
@onready var library: ResourceLibrary = Utils.quick_add(self, ResourceLibrary)

## The 3D Camera.
@onready var camera: Camera = Utils.quick_add(self, Camera)

## Current cursor object.
@onready var ghost: Ghost = Utils.quick_add(self, Ghost)

## Current grid board.
@onready var board: Board

## Audio player.
@onready var audio: AudioPlayer = Utils.quick_add(self, AudioPlayer)

## The HUD menu.
@onready var menu: Menu = Utils.quick_add(self, Menu)

## Triggers when mouse is hovering over object
signal ObjectHighlighted(object: Object3D)

#endregion
#region Overrides

func _ready() -> void:
	camera.position = Vector3(0, 5, 7)
	var decal: MeshInstance3D = MeshUtils.create_decal("res://obj/Coordinates.png", Vector3(0, 1, 0))
	create_board(8, 8, 8)
	board.add_child(decal)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		audio.play_sound("snd_click")
	if event is InputEventKey:
		check_quit(event)
		toggle_mouse_mouse(event)

#endregion
#region Methods

func create_board(x: int, y: int, z: int):
	if board:
		board.queue_free()
	board = Utils.quick_add(self, Board, x, y, z)

## If ESC is pressed, close.
func check_quit(event: InputEventKey) -> void:
	if event.key_label == KEY_ESCAPE and event.pressed and event.echo == false:
		get_tree().quit()

func toggle_mouse_mouse(event: InputEventKey) -> void:
	if event.key_label == KEY_Q and event.pressed and event.echo == false:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

#endregion
