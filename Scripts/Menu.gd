extends Node2D


func _on_Button_pressed():
	SceneTransition.change_scene("res://Scenes/level1.tscn")

onready var ui_layer = $CanvasLayer

func _ready():
	$outofbounds.connect("out_of_bounds", self, "_on_out_of_bounds")


func _on_volume_slider_value_changed(value):
	Jukebox.audio_player.volume_db = value

func _on_out_of_bounds(is_out_of_bounds):
	ui_layer.visible != is_out_of_bounds


func _on_GotoLevelEditor_pressed():
	SceneTransition.change_scene("res://Scenes/LevelEditor.tscn")
