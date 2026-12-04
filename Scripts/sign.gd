extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

export var sign_text = ""
onready var sign_text_ui = $"Panel/sign text"
onready var panel = $Panel
export var is_visible = false
onready var anim_player = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	panel.visible = is_visible
	sign_text_ui.text = str(sign_text)
	if is_visible:
		anim_player.play("show")


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_sign_body_entered(body):
	if body.is_in_group("player") and not is_visible:
		panel.visible = true
		sign_text_ui.visible = false
		is_visible = true
		$click.play()
		anim_player.play("show")
		sign_text_ui.visible = true


func _on_sign_body_exited(body):
	if body.is_in_group("player"):
		anim_player.play("hide")
		is_visible = false
		if not anim_player.is_playing():
			panel.visible = false
			

func hide_sign():
		panel.visible = false


func _on_AnimationPlayer_animation_finished(anim_name):
	if anim_name == "hide":
		hide_sign()
