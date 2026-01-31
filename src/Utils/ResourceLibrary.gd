## A collection of loaded resources to minimize the load time
class_name ResourceLibrary
extends Node
#region Vars

## Library of loaded resources.
var instances: Dictionary = {}

#endregion
#region Methods

## Saves and returns resource data
func load_resource(path: String):
	if path not in instances:
		var resource = load(path)
		if resource is PackedScene:
			instances[path] = resource.instantiate()
		else:
			instances[path] = resource
	return instances[path]

#endregion
