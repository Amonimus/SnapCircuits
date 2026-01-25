## Base class for electrical components
@abstract
class_name Electric
extends Component
#region Vars

## A list of object's ports.
var ports: Array[Port] = []

## If power is already propagnated.
var power_processed: bool

## If ground already propagnated.
var ground_processed: bool

## Power voltage.
var power_v: float

## Ground voltage.
var ground_v: float

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	add_port(Vector2i(0, 0))

#endregion
#region Methods

## Creates a new Port.
func add_port(_position: Vector2i) -> void:
	var port: Port = Utils.quick_add(self, Port, self, _position)
	ports.append(port)

## Sets the voltage to zero.
func reset() -> void:
	power_v = 0
	power_processed = false
	ground_v = 0
	ground_processed = false
	for port in ports:
		port.color_wire()

## Applies power voltage.
func set_power(_power_v: float) -> void:
	Debugger.info(self, " ", data, " is getting power")
	power_v = _power_v
	power_processed = true
	for pillar in pillars:
		pillar.color_wire()
	for port in ports:
		port.set_power(power_v)

## Applies ground voltage.
func set_ground(_ground_v: float) -> void:
	Debugger.info(self, " ", data, " is getting ground")
	ground_v = _ground_v
	ground_processed = true
	for pillar in pillars:
		pillar.color_wire()
	for port in ports:
		port.set_ground(ground_v)

#endregion
