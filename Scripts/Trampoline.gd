extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
signal player_on_trampoline(state)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.



func _on_Trampoline_body_entered(body):
	if body.is_in_group("player"):
		emit_signal("player_on_trampoline", true)

func _on_Trampoline_body_exited(body):
	if body.is_in_group("player"):
		emit_signal("player_on_trampoline", false)
