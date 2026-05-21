extends StaticBody2D
@onready var animation_player = $AnimationPlayer
func _on_death_zone_body_entered(_body):
	if _body is Player:
		_body.die()
