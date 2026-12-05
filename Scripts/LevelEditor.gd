
extends Node2D


onready var editor_ui = $"%EditorUI"
onready var editor_camera = $"%EditorCamera"
onready var layers = $Level/Layers
onready var save_dialog = $EditorUI/UI/SaveDialog

func _ready():
	pass

func _process(delta):
	editor_ui.get_node("CameraCoordinates").text = str(editor_camera.position)
	get_global_mouse_position()
	


func _on_SaveButton_pressed():
	save_dialog.current_file = "level.json"
	save_dialog.popup()



func _on_ClearButton_pressed():
	for child in layers.get_children():
		child.clear()


func serialize_tilemap(tilemap: TileMap) -> Array:
	var cells = []
	
	for cell in tilemap.get_used_cells():
		var tile_id = tilemap.get_cellv(cell)
		cells.append({
			"x": cell.x,
			"y": cell.y,
			"tid": tile_id
		})
		
	return cells
	
func serialize_level() -> Dictionary:
	var data = {
		"layers": {}
	}
	
	for child in layers.get_children():
		data["layers"][child.name] = serialize_tilemap(child)
		
	return data
	
func deserialize_tilemap(tilemap: TileMap, cells: Array):
	tilemap.clear()

	for cell in cells:
		tilemap.set_cellv(
			Vector2(cell["x"], cell["y"]),
			cell["tid"]
		)


func _on_SaveDialog_file_selected(path):
	var data = serialize_level()
	
	var file = File.new()
	var error = file.open(path, File.WRITE)
	if error != OK:
		print("Failed to open file for reading, ", error)
		return
	file.store_string(to_json(data))
	file.close()
	print("Level Saved")


func _on_BackToMenu_pressed():
	get_tree().change_scene("res://Scenes/Menu.tscn")


func _on_HidePalette_pressed():
	if $EditorUI/UI/VBoxContainer/TilePalette.visible:
		$EditorUI/UI/VBoxContainer/Toolbar/HidePalette.text = "Show Palette".to_upper()
	else:
		$EditorUI/UI/VBoxContainer/Toolbar/HidePalette.text = "Hide Palette".to_upper()
	$EditorUI/UI/VBoxContainer/TilePalette.visible = !$EditorUI/UI/VBoxContainer/TilePalette.visible
