extends CharacterBody2D
var speed = -215
func _physics_process(_delta):
	velocity.x = speed
	move_and_slide()
	if global_position.x < -200:
		queue_free()
		print("Deleted")
func _on_block_body_entered(_body):
	if _body is Player:
		_body.die()
func _on_score_area_body_entered(_body):
	if _body is Player:
		_body.scored_point()
func stop():
	speed = 0
