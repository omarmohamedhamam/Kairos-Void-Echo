extends Control

@onready var click: AudioStreamPlayer = $click
@onready var start: AudioStreamPlayer = $start


func _ready() -> void:
	start.play()


func _on_play_pressed() -> void:
	click.play() 
	
	await get_tree().create_timer(0.2).timeout 
	
	get_tree().change_scene_to_file("res://Assets/scene/world.tscn")
	Global.enemy = 0
	Global.time = 0
	Global.restart = 0

func _on_exit_pressed() -> void:
	click.play()   
	await get_tree().create_timer(0.2).timeout
	get_tree().quit()
