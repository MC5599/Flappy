extends Node2D
@onready var block_spawner = $BlockSpawner
@onready var ground = $Ground
@onready var hud = $Hud
var score = 0
var high_score = 0
var save_file_path = "user://save_game.dat"
func _ready():
	hud.set_score(score)
	load_high_score()
func _on_player_game_started():
	block_spawner.start()
	hud.hide_start_menu()
func _on_player_died():
	block_spawner.stop()
	if score > high_score:
		high_score = score
		save_high_score()
	hud.show_game_over_screen(score, high_score)
	ground.animation_player.pause()
	get_tree().call_group("blocks", "stop")
func _on_player_scored():
	score += 1
	hud.set_score(score)
func save_high_score():
	var save_data = FileAccess.open(save_file_path, FileAccess.WRITE)
	save_data.store_var(high_score)
	save_data.close()
func load_high_score():
	if FileAccess.file_exists(save_file_path):
		var save_data = FileAccess.open(save_file_path, FileAccess.READ)
		high_score = save_data.get_var()
		save_data.close()
