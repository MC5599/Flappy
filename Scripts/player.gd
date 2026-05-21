extends RigidBody2D
class_name Player
signal game_started
signal died
signal scored
@onready var animation_player = $AnimationPlayer
@onready var flap_sound = $FlapSound
@onready var hit_sound = $HitSound
@onready var score_sound = $ScoreSound
var started = false
var is_alive = true
var flap_force = -340
var angular_force_fall = 5
var angular_force_fly = -8
var max_rotate_down = 90
var max_rotate_up = -30
func _physics_process(_delta):
	if Input.is_action_just_pressed("flap") && is_alive:
		if !started:
			start_game()
		flap()
	if rotation_degrees <= max_rotate_up:
		rotation_degrees = max_rotate_up
		angular_velocity = 0
	if linear_velocity.y > 0:
		if rotation_degrees <= max_rotate_down:
			angular_velocity = angular_force_fall
		else:
			angular_velocity = 0
func start_game():
	started = true
	gravity_scale = 1
	game_started.emit()
func flap():
	linear_velocity.y = flap_force
	angular_velocity = angular_force_fly
	animation_player.play("flap")
	flap_sound.play()
func die():
	if is_alive:
		is_alive = false
		died.emit()
		hit_sound.play()
func scored_point():
	if is_alive:
		scored.emit()
		score_sound.play()
