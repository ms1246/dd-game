extends RigidBody2D

var is_ready_to_explode = false
export (NodePath) var tilemap_path
onready var tilemap = null

# Variables
export var explosion_radius = 20 # Radius in tiles
export var explosion_timer = 2.0 # Time in seconds before detonation
export var explosion_force = 50 # Adjustable for effects like pushing players
onready var explosion_sfx = $explosion_sfx

func _ready():
	tilemap = get_node(tilemap_path)

func set_ready(state):
	is_ready_to_explode = state

func explode():
	if is_ready_to_explode:
		$AnimationPlayer.play("explode")
		yield(get_tree().create_timer(explosion_timer), "timeout")
		var tnt_cell = tilemap.world_to_map(global_position)
		tnt_cell = tnt_cell / Vector2(3,3)
		# Destroy tiles within the explosion radius
		for x in range(-explosion_radius, explosion_radius + 1):
			for y in range(-explosion_radius, explosion_radius + 1):
				var offset = Vector2(x, y)
				var cell_position = tnt_cell + offset
				# Check if the cell is within the radius
				if offset.length() <= explosion_radius:
				# Remove the tile at the cell position
					tilemap.set_cellv(cell_position, -1) # -1 removes the tile
		print("Boom! TNT exploded.")
		explosion_sfx.play()
		$explosion.play("default")
		$Tnt.visible = false
		# Remove the TNT or replace it with an explosion effect



func _on_explosion_animation_finished():
	visible = false
	queue_free()
