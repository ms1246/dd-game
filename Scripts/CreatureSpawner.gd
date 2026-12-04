extends Node2D

# Settings
export var creature_scene: PackedScene = preload("res://Prefabs/ambient creature.tscn")
export var spawn_area = Rect2(Vector2(0, 0), Vector2(500, 500))  # Area to spawn creatures
export var creature_count = 5  # Number of creatures to spawn
export var change_color = true
func _ready():
	for _i in range(creature_count):
		spawn_creature()

func spawn_creature():
	var creature = creature_scene.instance()
	var random_position = spawn_area.position + Vector2(randf() * spawn_area.size.x, randf() * spawn_area.size.y)
	creature.position = to_local(random_position)
	if change_color:
		# Assign a random color to the creature
		creature.modulate = Color(randf(), randf(), randf(), 1)  # Random RGB, fully opaque
	
	add_child(creature)

