## A piece that represent a connection
@abstract
class_name Wire
extends Object3D
#region Vars

## Component the wire is connected from.
var from: Electric

## Component the wire is connected to.
var to: Electric

#endregion
#region Methods

## Changes object's wire color.
func change_wire_color(color: Color) -> void:
	var wire: MeshInstance3D = find_child("Wire", true, false)
	if wire:
		var material: StandardMaterial3D = StandardMaterial3D.new()
		material.albedo_color = color
		MeshUtils.override_mesh_material(wire, material)

## Applies color to the wire depending on the voltage
func color_wire() -> void:
	if from:
		if from.power_v > 0 and from.ground_v > 0:
			change_wire_color(Color.YELLOW)
		elif from.power_v > 0 and from.ground_v == 0:
			change_wire_color(Color.GREEN)
		elif from.power_v == 0 and from.ground_v > 0:
			change_wire_color(Color.BLUE)
		else:
			change_wire_color(Color.WHITE)
	else:
		change_wire_color(Color.WHITE)

## Applies power voltage.
func power_propagate(power_v, ground_v) -> void:
	color_wire()
	if to and from:
		Debugger.debug(self, " ", to, " ", to.data, " port is connected below with ", from, " ", from.data)
	Debugger.debug("Passing power: " + str(power_v) + "; Passing ground: " + str(ground_v))
	if to:
		if power_v and not to.power_processed:
			to.power_propagate(power_v, null)
		if ground_v and not to.ground_processed:
			to.power_propagate(null, ground_v)
	if from:
		if power_v and not from.power_processed:
			from.power_propagate(power_v, null)
		if ground_v and not from.ground_processed:
			from.power_propagate(null, ground_v)
