extends CharacterBody2D

@onready var loseAudio: AudioStreamPlayer = $CanvasLayer/lose/lose
@onready var hit: AudioStreamPlayer = $hit
@onready var shoot: AudioStreamPlayer = $shoot
@onready var click: AudioStreamPlayer = $click

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var shoot_abeling = true
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var timer_game: Label = $"CanvasLayer/Panel/timer game"
@onready var potint: Label = $CanvasLayer/Panel/potint
@onready var health: Label = $CanvasLayer/Panel/health
var healthCount = 10
@onready var shoot_timer: Label = $"CanvasLayer/Panel/shoot timer"
@onready var timer: Timer = $CanvasLayer/Panel/Timer
@onready var panel: Panel = $CanvasLayer/Panel
@onready var lose: Panel = $CanvasLayer/lose
@onready var killes: Label = $CanvasLayer/lose/killes
@onready var time: Label = $CanvasLayer/lose/time
var stop = false
@onready var game_timer: Timer = $"CanvasLayer/Panel/game timer"

func _ready() -> void:
	panel.visible = true
	lose.visible = false

func _process(delta: float) -> void:
	if healthCount == 0:
		die()
	if shoot_abeling == true:
		shoot_timer.text = "Can shoot"
	elif shoot_abeling == false:
		shoot_timer.text = "cann't shoot"
	look_at(get_global_mouse_position())
	potint.text = "Killes : " + str(Global.enemy)

	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("shoot") and shoot_abeling == true:
		get_tree().call_group("camera", "shake_camera", 0.2, 10.0)
		shoot.play()
		animation_player.play("shoot")
		shoot_abeling = false

func hate():
	hit.play()
	healthCount -= 1
	health.text = "Health : " + str(healthCount)

func die():
	get_tree().paused = true
	loseAudio.play()
	panel.visible = false
	lose.visible = true
	killes.text = "Killes : " + str(Global.enemy)
	time.text = "Time : " + str(Global.time)
func _on_shooter_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		print("kill")
		Global.enemy += 1
		body.die()
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	shoot_abeling = true
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	click.play()
	Global.enemy = 0
	Global.time = 0
	Global.restart = 0
	pass # Replace with function body.


func _on_quik_pressed() -> void:
	click.play()
	get_tree().quit()
	pass # Replace with function body.


func _on_restart_2_pressed() -> void:
	get_tree().reload_current_scene()
	click.play()
	Global.enemy = 0
	Global.time = 0
	Global.restart = 0
	pass # Replace with function body.


func _on_quik_2_pressed() -> void:
	click.play()
	get_tree().quit()
	pass # Replace with function body.


func _on_home_2_pressed() -> void:
	click.play()
	get_tree().change_scene_to_file("res://Assets/scene/home.tscn")
	pass # Replace with function body.


func _on_home_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Assets/scene/home.tscn")
	click.play()
	pass # Replace with function body.


func _on_pused_pressed() -> void:
	if stop == false:
		get_tree().paused = true
		game_timer.paused = true
		stop = true
	elif stop == true:
		get_tree().paused = false
		game_timer.paused = false
		stop = false
	pass # Replace with function body.
