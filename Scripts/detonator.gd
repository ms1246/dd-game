extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var unpressed = $unpressed
onready var pressed = $pressed

export (NodePath) var detonation_pad_path
onready var detonation_pad = null

# Called when the node enters the scene tree for the first time.
func _ready():
	detonation_pad = get_node(detonation_pad_path)
	detonation_pad.connect("tnt_ready", self, "_on_tnt_ready")
	pressed.visible = false
	unpressed.visible = true


var is_tnt_ready = false

func _on_tnt_ready(state):
	is_tnt_ready = state


func _on_detonator_body_entered(body):
	if body.is_in_group("player"):
		pressed.visible = true
		unpressed.visible = false
		$boop.play()
		if is_tnt_ready:
			detonation_pad.explode()


func _on_detonator_body_exited(body):
	if body.is_in_group("player"):
		pressed.visible = false
		unpressed.visible = true
