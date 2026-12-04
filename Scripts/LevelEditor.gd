
extends Node2D

onready var editor_camera = $"%EditorCamera"

export var camera_speed = 500.0
export var zoom_speed = 0.1
export var min_zoom = 0.25
export var max_zoom = 3.0
export var tile_size = 8.0

var camera_target = Vector2.ZERO

enum TileLayer {
	GROUND,
	DECORATION,
	COLLISION,
	FOREGROUND
}

export (int, "Ground", "Decoration", "Collision", "Foreground") var current_layer = 0

onready var layers = [
	$Layers/Layer1
]

func get_current_tilemap():
	return layers[current_layer]

func _ready():
	camera_target = editor_camera.position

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

		editor_camera.position = camera_target

	# Zoom
	if Input.is_action_just_pressed("zoom_in"):
		editor_camera.zoom -= Vector2(zoom_speed, zoom_speed)

	if Input.is_action_just_pressed("zoom_out"):
		editor_camera.zoom += Vector2(zoom_speed, zoom_speed)

	editor_camera.zoom.x = clamp(editor_camera.zoom.x, min_zoom, max_zoom)
	editor_camera.zoom.y = clamp(editor_camera.zoom.y, min_zoom, max_zoom)
	
	if Input.is_mouse_button_pressed(BUTTON_LEFT):
		add_tile_at_mouse_position()

	if Input.is_mouse_button_pressed(BUTTON_RIGHT):
		remove_tile_at_mouse_position()


## TODO
func add_tile_at_mouse_position(tile_id = 1):
	print("THIS")
	var mouse_pos = get_global_mouse_position()
	var cell_pos = get_current_tilemap().world_to_map(mouse_pos)  # Convert mouse position to cell position
	if get_current_tilemap().get_cellv(cell_pos) == -1:
		# Set the tile and mark the chunk as modified
		get_current_tilemap().set_cellv(cell_pos, tile_id)  # Change to the desired tile type

# Remove tile at mouse position
func remove_tile_at_mouse_position():
	var mouse_pos = get_global_mouse_position()
	var cell_pos = get_current_tilemap().world_to_map(mouse_pos)  # Convert mouse position to cell position
	if (get_current_tilemap().get_cellv(cell_pos) != -1):
		get_current_tilemap().set_cellv(cell_pos, -1)  # Set to -1 to remove the tile


func _input(event):
	if event is InputEventMouseButton:
		print("OK", event.button_index)
		if event.button_index == BUTTON_LEFT and event.pressed:  # Left mouse button to add tile
			add_tile_at_mouse_position()
		elif event.button_index == BUTTON_RIGHT and event.pressed:  # Right mouse button to remove tile
			remove_tile_at_mouse_position()
