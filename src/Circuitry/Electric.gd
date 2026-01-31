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

#endregion
#region Methods

## Creates a new Port.
func add_port(_x: int, _y: int) -> void:
	var port: Port = Utils.quick_add(self, Port, self, _x, _y)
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
func power_propagate(_power_v, _ground_v) -> void:
	if _power_v:
		Debugger.info(self, " ", data, " is getting power: "+str(_power_v))
		power_v = _power_v
		power_processed = true
	if _ground_v:
		Debugger.info(self, " ", data, " is getting ground: "+str(_ground_v))
		ground_v = _ground_v
		ground_processed = true
	for pillar in pillars:
		pillar.color_wire()
	for port in ports:
		port.power_propagate(power_v, ground_v)

## Action to take on each time step.
func on_step() -> void:
	pass

#endregion
