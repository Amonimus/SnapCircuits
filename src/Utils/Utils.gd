## Utilty functions
class_name Utils
#region Vars

## Lists all loaded classes in the project.
static var classes: Array[Dictionary] = ProjectSettings.get_global_class_list()

#endregion
#region Methods

## Creates a Node and automatically uses add_child to parent it.
static func quick_add(parent: Node, cls: Object, ...args: Array) -> Node:
	## Debug print
	var _debug_print = func():
		var classname: String = find_classname(cls)
		var debug_string: String = str(parent) + ": Creating: " + classname
		if args.size() > 0:
			debug_string += " with " + str(args)
		Debugger.debug(debug_string)

	#_debug_print.call()
	var node: Node = cls.new.callv(args)
	parent.add_child(node)
	return node

## Returns [GDScript] of the select class.
static func find_script(classname: String) -> GDScript:
	for cls in classes:
		if cls.class == classname:
			#TODO: Native classes may not have a script.
			var script: GDScript = load(cls.path)
			return script
	return null

## Returns class of the select [GDScript].
static func find_classname(script: Object):
	var classname: String
	if is_native_class(script):
		var script_temp: Object = script.new()
		classname = script_temp.get_class()
		script_temp.queue_free()
	else:
		for cls in classes:
			if cls.path == script.resource_path:
				classname = cls.class
				break
	if not classname:
		classname = script.get_class()
	return classname

## Deletes all of object's child nodes from memory.
static func free_children(node: Node) -> void:
	for child in node.get_children():
		node.remove_child(child)
		child.queue_free()

## Checks if the select class callable is native and thus is not a Node.
static func is_native_class(cls: Object) -> bool:
	return str(cls).begins_with("<GDScriptNativeClass#")

#endregion
