extends Node2D

var ball_scene = preload("res://Assets/scene/enemy.tscn")

# متغيرات للتحكم
var time_passed: float = 0.0
var difficulty_factor: float = 1.0

func _ready() -> void:
	var timer = Timer.new()
	timer.wait_time = 2.0
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	timer.start()

func _process(delta: float) -> void:
	time_passed += delta
	difficulty_factor = min(1.0 + (time_passed * 0.05), 3.0)

func _on_timer_timeout() -> void:
	spawn_new_ball()

func spawn_new_ball():
	var new_ball = ball_scene.instantiate()
	
	var random_angle = randf_range(0, PI * 2)
	var random_distance = randf_range(450, 550)
	var offset = Vector2(cos(random_angle), sin(random_angle)) * random_distance
	
	new_ball.global_position = Vector2(400, 300) + offset # (400,300) هي مركز الشاشة
	
	new_ball.speed = randf_range(100, 300) * difficulty_factor
	
	get_tree().root.add_child(new_ball)
