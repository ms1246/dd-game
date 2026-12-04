extends Area2D

export (NodePath) var tnt_path
onready var tnt = null

signal tnt_ready(state)

func _ready():
	tnt = get_node(tnt_path)
	
func explode():
	tnt.explode()


func _on_body_exited(body):
	if body.is_in_group("tnt") and body == tnt:
		tnt.set_ready(false)
		emit_signal("tnt_ready", false)


func _on_detonation_pad_body_entered(body):
	if body.is_in_group("tnt") and body == tnt:
		tnt.set_ready(true)
		emit_signal("tnt_ready", true)


func _on_detonation_pad_body_exited(body):
	if body.is_in_group("tnt") and body == tnt:
		tnt.set_ready(false)
		emit_signal("tnt_ready", false)
