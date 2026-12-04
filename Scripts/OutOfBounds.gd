extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var offbcam = $Camera2D
var previous_cam = null
signal out_of_bounds(is_out_of_bounds)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_outofbounds_body_entered(body):
	if body.is_in_group("player"):
		for cam in get_tree().get_nodes_in_group("cameras"):
			if cam.current:
				previous_cam = cam
				break
		offbcam.make_current()
		emit_signal("out_of_bounds", true)


func _on_outofbounds_body_exited(body):
	if body.is_in_group("player"):
		print("UTO")
		print(previous_cam)
		if is_instance_valid(previous_cam):
			previous_cam.current = true
			emit_signal("out_of_bounds", false)
