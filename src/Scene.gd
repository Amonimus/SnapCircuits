class_name RootScene
extends Node3D
#region Vars

## Board
var grid: Grid = Grid.new(8, 8, 8)

## Current object
var ghost: Ghost = Ghost.new()

signal LayoutChanged

#endregion
#region Overrides

func _ready() -> void:
	make_floor()
	add_child(ghost)
	var s = Battery.new(2, 4, 0)
	add_child(s)
	var g = Ground.new(5, 4, 0)
	add_child(g)
	LayoutChanged.connect(_on_layout_changed)

func _process(_delta):
	check_quit()

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.key_label == KEY_TAB and event.pressed and event.echo == false:
			$Menu.visible = !$Menu.visible

#endregion
#region Methods

func _on_layout_changed():
	for child in get_children():
		if child is Component:
			child.power_processed = false
			child.ground_processed = false
	for child in get_children():
		if child is Battery:
			child.set_power(false)
		if child is Ground:
			child.set_ground(false)
	for child in get_children():
		if child is Component:
			child.power_processed = false
			child.ground_processed = false
	for child in get_children():
		if child is Battery:
			child.set_power(true)
		if child is Ground:
			child.set_ground(true)

## If ESC is pressed, close
func check_quit():
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit()

## Constructs board's base
func make_floor():
	for x in range(grid.size.x):
		for y in range(grid.size.y):
			var piece: FloorPiece = FloorPiece.new(x, y, -1)
			add_child(piece)

func add_to_grid(node: GridPiece) -> void:
	grid.set_at(node, node.x, node.y, node.z)
	add_child(node)

#endregion
