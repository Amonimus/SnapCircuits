## The gridboard where the [Component]s are placed.
class_name Board
extends Node3D
#region Vars

## The board's 3D grid.
var grid: Grid

## A node list of [Component]s.
@onready var components: Node = Utils.quick_add(self, Node)

## A node list of [Wire]s.
@onready var wires: Node = Utils.quick_add(self, Node)

## Triggers when a new component is added or removed. Resets the power states.
signal LayoutChanged

## Minimap.
var minimap: Minimap = Utils.quick_add(self, Minimap, self)

#endregion
#region Overrides

func _init(x: int, y: int, z: int) -> void:
	grid = Grid.new(x, y, z)

func _ready() -> void:
	LayoutChanged.connect(_on_layout_changed)
	_make_floor()
	_test_build()
	LayoutChanged.emit()

func _on_layout_changed() -> void:
	reset()
	on_step()

#endregion
#region Methods

## Presets starting components.
func _test_build() -> void:
	var platform: CompositePlatform = CompositePlatform.new(0, 0, 0, 3, 2)
	add_to_grid(platform)

## Constructs board's floor.
func _make_floor() -> void:
	for x in range(grid.size.x):
		for y in range(grid.size.y):
			Utils.quick_add(self, FloorPiece, x, y, -1)

## Adds the component to the grid array.
func add_to_grid(component) -> void:
	#TODO: Make it a component's method?
	for _x in range(component.size.x):
		for _y in range(component.size.y):
			grid.set_at(
				component,
				component.x-component.get_anchor().x+_x,
				component.y-component.get_anchor().y+_y,
				component.z
			)
	components.add_child(component)

## Clears the voltage of all components.
func reset() -> void:
	for child in components.get_children():
		child.reset()
	for wire in wires.get_children():
		wire.color_wire()

## Action to take on each time step.
func on_step() -> void:
	for child in components.get_children():
		if child is Power:
			child.on_step()
		if child is Ground:
			child.on_step()

#endregion
