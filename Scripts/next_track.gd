extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var track_id = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	Jukebox.play_track(track_id)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
