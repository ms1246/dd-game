
extends Node2D

export var cell_size = 8
export var grid_color = Color(0.35, 0.35, 0.35, 0.5)
export var axis_color = Color(0.8, 0.8, 0.8, 0.8)

onready var camera = $"%EditorCamera"

func _process(_delta):
	update()

func _draw():
	var viewport_size = get_viewport_rect().size

	# Camera position and zoom
	var cam_pos = camera.get_camera_position()
	var zoom = camera.zoom

	# Visible world boundaries
	var half_width = viewport_size.x * zoom.x / 2.0
	var half_height = viewport_size.y * zoom.y / 2.0

	var left = cam_pos.x - half_width
	var right = cam_pos.x + half_width
	var top = cam_pos.y - half_height
	var bottom = cam_pos.y + half_height

	# Convert world coordinates to Grid local coordinates
	var inv_transform = global_transform.affine_inverse()

	var p1 = inv_transform.xform(Vector2(left, top))
	var p2 = inv_transform.xform(Vector2(right, bottom))

	left = min(p1.x, p2.x)
	right = max(p1.x, p2.x)
	top = min(p1.y, p2.y)
	bottom = max(p1.y, p2.y)

	var start_x = int(floor(left / cell_size)) * cell_size
	var end_x = int(ceil(right / cell_size)) * cell_size

	var start_y = int(floor(top / cell_size)) * cell_size
	var end_y = int(ceil(bottom / cell_size)) * cell_size

	# Vertical lines
	for x in range(start_x, end_x + 1, cell_size):
		var color = axis_color if x == 0 else grid_color
		draw_line(Vector2(x, top), Vector2(x, bottom), color, 1.0)

	# Horizontal lines
	for y in range(start_y, end_y + 1, cell_size):
		var color = axis_color if y == 0 else grid_color
		draw_line(Vector2(left, y), Vector2(right, y), color, 1.0)
