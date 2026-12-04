extends Node2D

# Movement variables
var speed = 100

# RayCast nodes for detecting edges or obstacles
onready var ray_cast_left = $RayCastLeft
onready var ray_cast_right = $RayCastRight

# Direction: 1 for right, -1 for left
var direction = 1


func _physics_process(delta):
	if ray_cast_left.is_colliding() and direction == -1:
		direction = 1 # Switch to moving right
	elif ray_cast_right.is_colliding() and direction == 1:
		direction = -1 # Switch to moving left

	position.x += speed * direction * delta
