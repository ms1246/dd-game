extends CanvasLayer


func change_scene(target):
	$AnimationPlayer.play("dissolve")
	yield($AnimationPlayer, "animation_finished")
	var _x= get_tree().change_scene(target)
	$AnimationPlayer.play_backwards("dissolve")

func restart_scene():
	$AnimationPlayer.play("dissolve")
	yield($AnimationPlayer, "animation_finished")
	var _x = get_tree().reload_current_scene()
	$AnimationPlayer.play_backwards("dissolve")
