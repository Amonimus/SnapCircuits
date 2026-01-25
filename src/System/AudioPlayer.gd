## Class to control game music and audio
class_name AudioPlayer
extends AudioStreamPlayer
#region Vars

## Root node
@onready var scene: RootScene = get_tree().get_current_scene()

## JSON with relative paths to audio files
var audio_data: Dictionary = preload("res://cfg/audio_data.json").data.duplicate()

## Current BGM name
var current_bgm: String = "bgm_stage1"

#endregion
#region Overrides

func _ready() -> void:
	# Converts audio files into preloaded [AudioStreamPlayer].
	for audio in audio_data:
		audio_data[audio]["data"] = load(audio_data[audio]["file"])

	finished.connect(_on_bgm_loop)
	play_music(current_bgm)

## When BGM stream ends, restarts current BGM.
func _on_bgm_loop() -> void:
	play_music(current_bgm)

## When SFX stream ends, removes SFX node.
func _on_audio_finished(audio_stream: AudioStreamPlayer) -> void:
	audio_stream.queue_free()

#endregion
#region Methods

## Starts a BGM stream by music name.
func play_music(bgm_name: String) -> void:
	if bgm_name == "none" or bgm_name not in audio_data:
		# Mute command
		stop()
		return

	#if scene.settings.debug_messages:
	#	Debugger.debug("BGM file: ", audio_data[bgm_name]["file"])
	stream = audio_data[bgm_name]["data"]
	if scene.settings.debug_messages:
		Debugger.debug("BGM loaded: ", bgm_name)
	var volume: float = audio_data[bgm_name]["volume"]
	#if scene.settings.debug_messages:
		#Debugger.debug("BGM volume: ", volume)
	volume = volume * scene.settings.music_volume
	#if scene.settings.debug_messages:
		#Debugger.debug("BGM total volume: ", volume)
	volume_db = linear_to_db(volume)

	play()

## Creates a SFX stream by effect's name.
func play_sound(snd_name: String) -> void:
	var audio_stream: AudioStreamPlayer = Utils.quick_add(self, AudioStreamPlayer)
	audio_stream.finished.connect(_on_audio_finished.bind(audio_stream))
	audio_stream.stream = audio_data[snd_name]["data"]
	if scene.settings.debug_messages:
		Debugger.debug("SFX loaded: ", snd_name)
	var volume: float = audio_data[snd_name]["volume"]
	#if scene.settings.debug_messages:
		#Debugger.debug("SFX volume: ", volume)
	volume = volume * scene.settings.sound_volume
	#if scene.settings.debug_messages:
		#Debugger.debug("SFX total volume: ", volume)
	audio_stream.volume_db = linear_to_db(volume)
	audio_stream.play()

#endregion
