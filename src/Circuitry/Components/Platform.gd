## A basecomponent that lies horizontally
class_name Platform
extends Electric
#region Vars

## A list of connectors to other platforms
var connectors: Array[Connector]

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender(model_path)

func _ready() -> void:
	connect_neighbours()

static func _get_path() -> String:
	return "res://obj/Platform1x1.glb"

#endregion
#region Funcs

## Applies power voltage.
func set_power(_power_v: float) -> void:
	super(_power_v)
	for connector in connectors:
		Debugger.debug(self, " ", data, " Handling connector from ", connector.from.data, " to ", connector.to.data)
		connector.set_power(power_v)

## Applies ground voltage.
func set_ground(_ground_v: float) -> void:
	super(_ground_v)
	for connector in connectors:
		Debugger.debug(self, " ", data, " Handling connector from ", connector.from.data, " to ", connector.to.data)
		connector.set_ground(ground_v)

## Creates connections between neighbour platforms.
func connect_neighbours() -> void:
	check_and_connect(x-1, y, z)
	check_and_connect(x+1, y, z)
	check_and_connect(x, y+1, z)
	check_and_connect(x, y-1, z)

## Inspects a platform exists at the coordinate and creates a Connector to it.
func check_and_connect(_x: int, _y: int, _z: int) -> void:
	var other: GridPiece = scene.board.grid.get_at(_x, _y, _z)
	if other is Platform:
		# Ensure self is not already connected
		for connection in other.connectors:
			if connection.to == self:
				return

		Utils.quick_add(
			scene.board.wires, Connector,
			self, other
		)

#endregion
