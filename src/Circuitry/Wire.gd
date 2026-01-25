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
#region Funcs

## Changes object's wire color.
func change_wire_color(color: Color) -> void:
	var wire: MeshInstance3D = find_child("Wire", true, false)
	if wire:
		var material: StandardMaterial3D = StandardMaterial3D.new()
		material.albedo_color = color
		_override_mesh_material(wire, material)

## Applies color to the wire depending on the voltage
func color_wire() -> void:
	if from.power_v > 0 and from.ground_v > 0:
		change_wire_color(Color.YELLOW)
	elif from.power_v > 0 and from.ground_v == 0:
		change_wire_color(Color.GREEN)
	elif from.power_v == 0 and from.ground_v > 0:
		change_wire_color(Color.BLUE)
	else:
		change_wire_color(Color.WHITE)

## Propagnates power voltage.
func set_power(power_v: float) -> void:
	color_wire()
	if to:
		if not to.power_processed:
			if from:
				print(self, " ", from, " ", from.data, " port is connected above with ", to, " ", to.data)
			to.set_power(power_v)
	else:
		if from:
			print(self, " ", from, " ", from.data, " port is not connected above")
	if from:
		if not from.power_processed:
			if to:
				print(self, " ", to, " ", to.data, " port is connected below with ", from, " ", from.data)
			from.set_power(power_v)
	else:
		if to:
			print(self, " ", from, " ", from.data, " port is not connected below")

## Propagnates ground voltage.
func set_ground(ground_v: float) -> void:
	color_wire()
	if to:
		if not to.ground_processed:
			if from:
				print(self, " ", from, " ", from.data, " port is connected above with ", to, " ", to.data)
			to.set_ground(ground_v)
	else:
		if from:
			print(self, " ", from, " ", from.data, " port is not connected above")
	if from:
		if not from.ground_processed:
			if to:
				print(self, " ", to, " ", to.data, " port is connected below with ", from, " ", from.data)
			from.set_ground(ground_v)
	else:
		if to:
			print(self, " ", from, " ", from.data, " port is not connected below")
