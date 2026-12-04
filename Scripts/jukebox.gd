extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

export var playlist: Array = [
	preload("res://Assets/Audio/DEP8 Intro.wav"),
	preload("res://Assets/Audio/DEP8 Loop.wav"),
	preload("res://Assets/Audio/beach level.mp3"),
	preload("res://Assets/Audio/golden drop.mp3")
]

var current_track_index: int = 0
export var loop_playlist: bool = true
onready var audio_player = AudioStreamPlayer.new()
export var volume = 0.0

func _ready():
	add_child(audio_player)
	if playlist.size() > 0:
		play_next_track()
		

func play_next_track():
	if current_track_index < playlist.size():
		audio_player.stream = playlist[current_track_index]
		audio_player.play()
		audio_player.connect("finished", self, "_on_track_finished")
	elif loop_playlist:
		current_track_index = 0
		play_next_track()
	else:
		print("Jukebox: Playlist finished")

func _on_track_finished():
	audio_player.disconnect("finished", self, "_on_track_finished")
	current_track_index += 1
	play_next_track()

# Public method to skip to the next track
func skip_to_next():
	audio_player.stop()
	audio_player.disconnect("finished", self, "_on_track_finished")
	current_track_index += 1
	if current_track_index >= playlist.size() and loop_playlist:
		current_track_index = 0
	play_next_track()

func play_track(track_id):
	if current_track_index == track_id:
		return
	audio_player.stream = playlist[track_id]
	audio_player.play()
	
