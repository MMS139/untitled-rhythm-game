extends CharacterBody2D

const SPEED = -640

func _physics_process(delta: float) -> void:
	if position.x < -1280:
		queue_free()
	
	velocity.x = SPEED
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().reload_current_scene()
