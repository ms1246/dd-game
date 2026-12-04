extends KinematicBody2D

# Variables for movement
var speed = 200     # Horizontal movement speed
var jump_force = -250 # Jump force (negative because gravity is positive)
var gravity = 1000     # Gravity applied to the character
var velocity = Vector2.ZERO # Current velocity of the character
var on_ladder = false


onready var jump_dust = $jump_dust

# Coyote time (time allowed to jump after leaving a platform)
var coyote_time = 0.2
var coyote_timer = 0.0

# Jump buffering (time to register a jump input before landing)
var jump_buffer_time = 0.2
var jump_buffer_timer = 0.0

# Dash mechanics
var dash_speed = 300
var dash_duration = 0.2
var dash_cooldown = 0.5
var can_dash = true
var is_dashing = false
var dash_timer = 0.0

var in_water = false

# onready var cam = $Camera2D

onready var jump_sfx = $sfxs/jump_sfx
onready var dash_sfx = $sfxs/jump_sfx
onready var bubble = $bubble

signal out_of_bounds(boolean)

func _ready():
	$CanvasLayer/Panel.visible = OS.has_touchscreen_ui_hint()
	for ladder in get_tree().get_nodes_in_group("ladder"):
		ladder.connect("player_on_ladder", self, "_on_ladder_state_changed")
		
	for water in get_tree().get_nodes_in_group("water"):
		water.connect("player_in_water", self, "_on_water_state_changed")
		
	for trampo in get_tree().get_nodes_in_group("trampoline"):
		trampo.connect("player_on_trampoline", self, "_on_trampo_state_changed")


func _on_ladder_state_changed(state):
	on_ladder = state
	
func _on_water_state_changed(state):
	in_water = state
	
func _on_trampo_state_changed(_state):
	if velocity.y > 1:
		jump_sfx.play()
		velocity.y = -500

func die():
	velocity.y = jump_force
	$sfxs/die_sfx.play()
	$CollisionShape2D.queue_free()
	yield(get_tree().create_timer(2), "timeout")
	SceneTransition.restart_scene()

# Input handling
func _process_input():
	velocity.x = 0  # Stop horizontal movement by default
	if Input.is_action_pressed("ui_right"):
		velocity.x += speed
	if Input.is_action_pressed("ui_left"):
		velocity.x -= speed

	# Jump buffering
	if Input.is_action_pressed("ui_up"):
		jump_buffer_timer = jump_buffer_time


# Start dash
func start_dash():
	is_dashing = true
	can_dash = false
	dash_timer = dash_duration
	velocity.x = dash_speed * (1 if velocity.x > 0 else -1)

# Physics calculations
func _process(delta):
	
	if Input.is_action_just_released("restart"):
		SceneTransition.restart_scene()
	_process_input()
	jump_dust.visible = false
	bubble.emitting = false
	if on_ladder:
		velocity = Vector2.ZERO  # Stop gravity
		if Input.is_action_pressed("ui_up"):
			velocity.y = -speed
		elif Input.is_action_pressed("ui_down"):
			velocity.y = speed
		elif Input.is_action_pressed("ui_right"):
			velocity.x = speed
		elif Input.is_action_pressed("ui_left"):
			velocity.x = -speed
	elif in_water:
		bubble.emitting = true
		# Apply gravity
		if not is_on_floor() and not on_ladder:
			velocity.y += gravity * delta
		if Input.is_action_pressed("ui_up"):
			velocity.y = -speed
		elif Input.is_action_pressed("ui_down"):
			velocity.y = speed
		elif Input.is_action_pressed("ui_right"):
			velocity.x = speed
		elif Input.is_action_pressed("ui_left"):
			velocity.x = -speed
	else:
		# Apply gravity
		if not is_on_floor() and not on_ladder:
			velocity.y += gravity * delta

		# Coyote time countdown
		if is_on_floor():
			coyote_timer = coyote_time
		else:
			coyote_timer -= delta

		# Jump if conditions are met
		if coyote_timer > 0 and jump_buffer_timer > 0:
			velocity.y = jump_force
			jump_sfx.play()
			coyote_timer = 0  # Reset coyote timer
			jump_buffer_timer = 0  # Reset jump buffer
			jump_dust.visible = true

		# Jump buffer countdown
		jump_buffer_timer -= delta

	# Move the character and handle collisions
	velocity = move_and_slide(velocity, Vector2.UP)
	



func _on_Player_out_of_bounds(boolean):
	pass
