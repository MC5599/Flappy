extends Node2D
@onready var spawn_timer = $SpawnTimer
var blocks_scene: PackedScene = preload("res://Scenes/blocks.tscn")
var max_y_position = -150
var min_y_position = 50
func _on_spawn_timer_timeout():
	var block = blocks_scene.instantiate()
	add_child(block)
	block.position.y = randf_range(min_y_position, max_y_position)
func start():
	spawn_timer.start()
func stop():
	spawn_timer.stop()
