extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var game_controller = $"%game controller"

onready var sprite = $Sprite
export var is_locked = true
export var closed_sprite = preload("res://Assets/Tiles/Door-close.png")
export var open_sprite = preload("res://Assets/Tiles/Door-open.png")
# Called when the node enters the scene tree for the first time.
func _ready():
	if is_locked:
		sprite.texture = closed_sprite
	else:
		sprite.texture = open_sprite

func _process(_delta):
	$CanvasLayer/key_no.text = str(game_controller.equipped_keys) + "/" + str(game_controller.total_keys) + " Keys"


func unlock():
	sprite.texture = open_sprite
	is_locked = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_Door_body_entered(body):
#	var collided_body = get_node(body)
	if body.is_in_group("player") and not is_locked:
		game_controller.go_next_level()
