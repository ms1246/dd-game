extends Node2D

# Movement settings
export var speed = 50  # Movement speed in pixels/second
export var move_range = Vector2(100, 100)  # Area within which the creature can move

var direction = Vector2.ZERO  # Current direction of movement
var start_position = Vector2.ZERO  # Starting position

func _ready():
	# Set the starting position
	start_position = position
	_pick_new_direction()
	# Start changing direction periodically
	randomize()
	$"%Timer".start(2 + randf() * 2)  # Timer to change direction randomly

func _process(delta):
	# Move in the current direction
	position += direction * speed * delta

	# Keep movement within range
	var offset = position - start_position
	if abs(offset.x) > move_range.x or abs(offset.y) > move_range.y:
		_pick_new_direction()

func _pick_new_direction():
	# Choose a random direction
	direction = Vector2(randf() * 2 - 1, randf() * 2 - 1).normalized()

func _on_Timer_timeout():
	# Periodically pick a new random direction
	_pick_new_direction()
