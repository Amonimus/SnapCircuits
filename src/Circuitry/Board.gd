## The gridboard where the components are placed.
class_name Board
extends Node3D
#region Vars

## The board's 3D grid.
var grid: Grid = Grid.new(8, 8, 8)

## A list of components
@onready var components: Node3D = Utils.quick_add(self, Node3D)

## A list of wirtes
@onready var wires: Node3D = Utils.quick_add(self, Node3D)

## Triggers when a new component is added or removed. Resets the power states.
signal LayoutChanged

#endregion
#region Overrides

func _ready() -> void:
	_make_floor()
	LayoutChanged.connect(_on_layout_changed)
	# Testing
	Utils.quick_add(self, CompositePlatform, 0, 0, 0)

func _on_layout_changed() -> void:
	reset()
	on_step()

#endregion
#region Methods

## Constructs board's floor.
func _make_floor() -> void:
	for x in range(grid.size.x):
		for y in range(grid.size.y):
			Utils.quick_add(self, FloorPiece, x, y, -1)

## Adds the component to the grid array.
func add_to_grid(component: Component) -> void:
	grid.set_at(component, component.x, component.y, component.z)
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
