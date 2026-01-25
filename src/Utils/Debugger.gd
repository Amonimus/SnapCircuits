## Debug printer
class_name Debugger

## Prints debug message
static func debug(...args: Array) -> void:
	var msg_str: String = "".join(args)
	print_rich("[color=green]"+Time.get_time_string_from_system()+" -- [b]DEBUG[/b] -- "+msg_str+"[/color]")

## Prints info message
static func info(...args: Array) -> void:
	var msg_str: String = "".join(args)
	print_rich("[color=cyan]"+Time.get_time_string_from_system()+" -- [b]INFO[/b]  -- "+msg_str+"[/color]")

## Prints error message
static func error(...args: Array) -> void:
	var msg_str: String = "".join(args)
	print_rich("[color=red]"+Time.get_time_string_from_system()+" -- [b]ERROR[/b] -- "+msg_str+"[/color]")
