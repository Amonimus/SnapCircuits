## Debug printer
class_name Debugger
#region Vars

##Message colors
static var colors: Dictionary = {
	"DEBUG": "green",
	"INFO": "cyan",
	"ERROR": "red",
}

#endregion
#region Methods

static func compose(level: String, args: Array) -> String:
	var level_upper: String = level.to_upper()
	var color_start: String = "[color=" + colors[level_upper] + "]"
	var timestamp: String = Time.get_time_string_from_system()
	var level_str: String = "[b]" + level_upper + "[/b]"
	var last_call: Dictionary = get_stack()[-2]
	var last_call_str: String = last_call.source + ":" + last_call.function + ":" + str(last_call.line)
	var msg_str: String = "".join(args)
	var color_end: String = "[/color]"
	var console_text: String = color_start+timestamp+" -- "+last_call_str+" -- "+level_str+" -- "+msg_str+color_end
	return console_text

## Prints debug message
static func debug(...args: Array) -> void:
	print_rich(compose("debug", args))

## Prints info message
static func info(...args: Array) -> void:
	print_rich(compose("info", args))

## Prints error message
static func error(...args: Array) -> void:
	print_rich(compose("error", args))

#endregion
