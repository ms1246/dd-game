extends PanelContainer

signal tile_selected(tile_id)

onready var grid = $ScrollContainer/GridContainer


var tileset: TileSet
var selected_button: TextureButton = null

func set_tileset(new_tileset: TileSet):
	tileset = new_tileset
	generate_palette()


func generate_palette():
	# Remove previously generated buttons
	for child in grid.get_children():
		child.queue_free()

	if tileset == null:
		return

	for id in tileset.get_tiles_ids():
		var texture = tileset.tile_get_texture(id)
		var region = tileset.tile_get_region(id)

		var atlas_texture = AtlasTexture.new()
		atlas_texture.atlas = texture
		atlas_texture.region = region

		var button = TextureButton.new()
		button.texture_normal = atlas_texture
		button.expand = true
		button.rect_min_size = Vector2(25, 25)
		button.hint_tooltip = tileset.tile_get_name(id)

		button.connect(
			"pressed",
			self,
			"_on_tile_pressed",
			[id]
		)
#		print(grid)
		grid.add_child(button)


func _on_tile_pressed(tile_id):
	if selected_button:
		selected_button.modulate = Color.white

	selected_button = grid.get_child(
		tileset.get_tiles_ids().find(tile_id)
	)

	selected_button.modulate = Color(0.6, 0.8, 1.0)

	emit_signal("tile_selected", tile_id)
