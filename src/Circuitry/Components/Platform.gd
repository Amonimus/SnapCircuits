## A base [Component] that lies horizontally.
class_name Platform
extends Electric
#region Vars

## A list of [Connector] to other platforms.
var connectors: Array[Connector]

#endregion
#region Overrides

func _ready() -> void:
	super()
	apply_blender(get_model_path("Platform"))
	add_port(0, 0)
	#TODO: Make it a setting
	connect_neighbours()

func power_propagate(_power_v, _ground_v) -> void:
	super(_power_v, _ground_v)
	for connector in connectors:
		Debugger.debug(self, " ", data, " Handling connector from ", connector.from.data, " to ", connector.to.data)
		connector.power_propagate(_power_v, _ground_v)

func delete() -> void:
	#TODO: Creates materials bug
	for this_connector in connectors:
		var neighbour: Platform = this_connector.to
		for other_connector in neighbour.connectors:
			if other_connector.to == self:
				other_connector.to = null
				neighbour.connectors.erase(other_connector)
				other_connector.delete()
			if other_connector.from == self:
				other_connector.from = null
				neighbour.connectors.erase(other_connector)
				other_connector.delete()
	super()

#endregion
#region Methods

## Creates connections between neighbour [Platform].
func connect_neighbours() -> void:
	check_and_connect(x-1, y, z)
	check_and_connect(x+1, y, z)
	check_and_connect(x, y+1, z)
	check_and_connect(x, y-1, z)

## Inspects if a [Platform] exists at the coordinate and creates a [Connector] to it.
func check_and_connect(_x: int, _y: int, _z: int) -> void:
	var other: GridPiece = scene.board.grid.get_at(_x, _y, _z)
	if other is Platform:
		# Ensure self is not already connected
		for connection in other.connectors:
			if connection.to == self:
				return

		add_connection(other)

## Creates a [Connector] to the [Platform].
#TODO: Move scene.board.wires to the Connector's init?
func add_connection(other: Platform):
		Utils.quick_add(
			scene.board.wires, Connector,
			self, other
		)

#endregion
