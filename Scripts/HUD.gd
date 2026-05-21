extends CanvasLayer
@onready var score_text = $ScoreText
@onready var start_menu = $StartMenu
@onready var game_over = $GameOver
func _ready():
	start_menu.visible = true
	game_over.visible = false
func set_score(new_score):
	score_text.text = str(new_score)
func hide_start_menu():
	var tween = get_tree().create_tween()
	tween.tween_property(start_menu, "modulate:a", 0, 0.5)
func show_game_over_screen(score, high_score):
	game_over._init_screen(score, high_score)
	game_over.visible = true
