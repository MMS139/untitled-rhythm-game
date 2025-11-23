extends CharacterBody2D

const tile_size = 64
var moving = false 
var input_dir
func _physics_process(delta: float) -> void:
	input_dir = Vector2.ZERO
	if Input.is_action_just_pressed("down"):
		input_dir = Vector2(0, 1)
		move()
	if Input.is_action_just_pressed("up"):
		input_dir = Vector2(0, -1)
		move()
	if Input.is_action_just_pressed("right"):
		input_dir = Vector2(1, 0)
		move()
	if Input.is_action_just_pressed("left"):
		input_dir = Vector2(-1, 0)
		move()
	velocity = input_dir * 20000 * delta

func move():
	if input_dir:
		if moving == false:
			moving = true
			var tween = create_tween()
			tween.tween_property(self, "position", position + input_dir*tile_size, 0.15)
			tween.tween_callback(move_false)

func move_false():
	moving = false 
