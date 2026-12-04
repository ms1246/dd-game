extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export (NodePath) var tilemap_to_hide_path
onready var tilemap = null

# Called when the node enters the scene tree for the first time.
func _ready():
	tilemap = get_node(tilemap_to_hide_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_show_behind_body_entered(body):
	if body.is_in_group("player"):
		tilemap.modulate = Color(1,1,1,0.5)

func _on_show_behind_body_exited(body):
	if body.is_in_group("player"):
		tilemap.modulate = Color(1,1,1,1)
