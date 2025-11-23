extends Node2D

var car = preload("res://car.tscn")
const rows = 7
var columns = 1
const car_spacing = 32
var is_there_beat = false

var total_time_in_seconds: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()

func inst(pos):
	var instance = car.instantiate()
	instance.position = pos
	add_child(instance)

func _on_timer_timeout() -> void:
	total_time_in_seconds += 0.1
	if not is_there_beat:
		for a in rows:
			inst(Vector2((64 + car_spacing), -64 * a))
	columns += 1
	beat_placement()

func beat_placement():
	var numbers = [1.0, 3.0, 4.0, 7.0]
	for num in numbers:
		if total_time_in_seconds >= num:
			is_there_beat = true
		else:
			is_there_beat = false
