class_name Stud
extends Component
#region Vars

var connectors: Array[Connector]

#endregion
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender("res://obj/Stud.glb")

#endregion
#region Funcs

func set_power(is_powered: bool):
	super(is_powered)
	if powered and grounded:
		for connector in connectors:
			connector.set_power(true)

func set_ground(is_grounded: bool):
	super(is_grounded)
	if powered and grounded:
		for connector in connectors:
			connector.set_power(true)

func connect_neighbours() -> void:
	#TODO: Make into object and count coordinates, avoid duplication
	check_and_connect(x-1, y, z)
	check_and_connect(x+1, y, z)
	check_and_connect(x, y+1, z)
	check_and_connect(x, y-1, z)

func check_and_connect(_x: int, _y: int, _z: int) -> void:
	var other = scene.grid.get_at(_x, _y, _z)
	if other is Stud:
		#TODO: Duplicates
		var connector = Connector.new(Vector2(x, y), Vector2(other.x, other.y), z)
		scene.add_child(connector)
		connectors.append(connector)

#endregion
