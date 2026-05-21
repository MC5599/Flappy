extends Control
@onready var score_text = $Panel/VBoxContainer/ScoreText
@onready var high_score_text = $Panel/VBoxContainer/HighScoreText
func _init_screen(score, high_score):
	score_text.text = "Score: " + str(score)
	high_score_text.text = "High_score: " + str(high_score)
func _on_retry_pressed():
	get_tree().reload_current_scene()
