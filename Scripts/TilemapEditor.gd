extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


enum TileLayer {
	GROUND,
	DECORATION,
	COLLISION,
	FOREGROUND
}

export (int, "Ground", "Decoration", "Collision", "Foreground") var current_layer = 0

onready var level = $"%Level"
onready var layers = [
	level.get_node("Layers/Ground")
]

export var default_tiles = preload("res://Assets/Tiles/Tiles.tres")

onready var editor_ui = $"%EditorUI"

var current_selected_tile = 1

func get_current_tilemap():
	return layers[current_layer]
	

# Called when the node enters the scene tree for the first time.
func _ready():
	yield(get_tree(), "idle_frame")
	var palette = editor_ui.get_node("UI/VBoxContainer/TilePalette")
	palette.set_tileset(get_current_tilemap().tile_set)
	palette.connect("tile_selected", self, "_on_tile_selected")
	if 1 == 2:
		for id in get_current_tilemap().tile_set.get_tiles_ids():
			print("Tile ID: ", id)
			print("Tile name: ", get_current_tilemap().tile_set.tile_get_name(id))

func _on_tile_selected(tile_id):
	current_selected_tile = tile_id


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _unhandled_input(event):
	if Input.is_mouse_button_pressed(BUTTON_LEFT):
		add_tile_at_mouse_position(current_selected_tile)

	if Input.is_mouse_button_pressed(BUTTON_RIGHT):
		remove_tile_at_mouse_position()
	if event is InputEventKey:
		if Input.is_action_just_pressed("next_tile"):
			current_selected_tile = default_tiles.get_tiles_ids()[(default_tiles.get_tiles_ids().find(current_selected_tile)%(default_tiles.get_tiles_ids().size()-1))+1]
		if Input.is_action_just_pressed("prev_tile"):
			current_selected_tile = default_tiles.get_tiles_ids()[(default_tiles.get_tiles_ids().find(current_selected_tile)%(default_tiles.get_tiles_ids().size()))-1]
		
func _process(delta):
	editor_ui.get_node("Currrent Block").text = get_current_tilemap().tile_set.tile_get_name(current_selected_tile)
	editor_ui.get_node("MouseCoordinates").text = "M: " + str(get_current_tilemap().world_to_map(get_global_mouse_position()))


func add_tile_at_mouse_position(tile_id = 1):
	var mouse_pos = get_global_mouse_position()
	
	var cell_pos = get_current_tilemap().world_to_map(mouse_pos)  # Convert mouse position to cell position
#	if get_current_tilemap().get_cellv(cell_pos) == -1:
		# Set the tile and mark the chunk as modified
	get_current_tilemap().set_cellv(cell_pos, tile_id)  # Change to the desired tile type

# Remove tile at mouse position
func remove_tile_at_mouse_position():
	var mouse_pos = get_global_mouse_position()
	var cell_pos = get_current_tilemap().world_to_map(mouse_pos)  # Convert mouse position to cell position
	if (get_current_tilemap().get_cellv(cell_pos) != -1):
		get_current_tilemap().set_cellv(cell_pos, -1)  # Set to -1 to remove the tile

