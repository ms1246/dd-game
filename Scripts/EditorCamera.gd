extends Camera2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

export var camera_speed = 500.0
export var zoom_speed = 0.1
export var min_zoom = 0.25
export var max_zoom = 3.0
export var tile_size = 8.0

var camera_target = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready():
	camera_target = position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var cam_move_vec = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)

	if cam_move_vec != Vector2.ZERO:
		# Move independently of zoom
		camera_target += cam_move_vec.normalized() * camera_speed * delta

		# Snap to tile size
		camera_target.x = round(camera_target.x / tile_size) * tile_size
		camera_target.y = round(camera_target.y / tile_size) * tile_size

		position = camera_target

	# Zoom
	if Input.is_action_just_pressed("zoom_in"):
		zoom -= Vector2(zoom_speed, zoom_speed)

	if Input.is_action_just_pressed("zoom_out"):
		zoom += Vector2(zoom_speed, zoom_speed)

	zoom.x = clamp(zoom.x, min_zoom, max_zoom)
	zoom.y = clamp(zoom.y, min_zoom, max_zoom)
