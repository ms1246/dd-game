extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var next_level:PackedScene = preload("res://Scenes/end scene.tscn")
export var total_keys = 1
export var equipped_keys = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	total_keys = get_tree().get_nodes_in_group("key").size()
	for key in get_tree().get_nodes_in_group("key"):
		key.connect("player_got_key", self, "_on_key_equip")


func _on_key_equip(_state):
	equipped_keys = equipped_keys + 1
	if equipped_keys == total_keys:
		for door in get_tree().get_nodes_in_group("door"):
			door.unlock()


func go_next_level():
	SceneTransition.change_scene(next_level.get_path())



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()
		
	if Input.is_action_just_released("next_level"):
		go_next_level()
