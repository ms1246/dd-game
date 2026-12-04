extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
signal player_on_ladder(state)


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_ladder_body_entered(body):
	if body.is_in_group("player"):
		emit_signal("player_on_ladder", true)


func _on_ladder_body_exited(body):
	if body.is_in_group("player"):
		yield(get_tree().create_timer(0.2), "timeout")
		emit_signal("player_on_ladder", false)
