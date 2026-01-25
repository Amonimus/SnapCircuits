## Game's root
class_name RootScene
extends Node3D
#region Vars

## Parameters
var settings: Dictionary = preload("res://cfg/settings.json").data

## Current cursor object.
@onready var ghost: Ghost = Utils.quick_add(self, Ghost)

## Current grid board.
@onready var board: Board = Utils.quick_add(self, Board)

## Audio player.
@onready var audio: AudioPlayer = Utils.quick_add(self, AudioPlayer)

## The HUD menu.
@onready var menu: Menu = Utils.quick_add(self, Menu)

## The 3D Camera.
@onready var camera: Camera = Utils.quick_add(self, Camera)

#endregion
#region Overrides

func _ready() -> void:
	camera.position = Vector3(0, 5, 7)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		audio.play_sound("snd_click")
	if event is InputEventKey:
		toggle_menu(event)
		check_quit(event)

#endregion
#region Methods

## Changed manu visibility.
func toggle_menu(event: InputEventKey) -> void:
	if event.key_label == KEY_TAB and event.pressed and event.echo == false:
		menu.visible = !menu.visible

## If ESC is pressed, close.
func check_quit(event: InputEventKey) -> void:
	if event.key_label == KEY_ESCAPE:
		get_tree().quit()

#endregion
