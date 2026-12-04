extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	
onready var pickup_sfx = $pickup_sfx


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

signal player_got_key(state)

func _on_Key_body_entered(body):
	if body.is_in_group("player"):
		pickup_sfx.play()
		visible = false
		$CollisionShape2D.queue_free()
		emit_signal("player_got_key", true)
		yield(get_tree().create_timer(1), "timeout")
		queue_free()
