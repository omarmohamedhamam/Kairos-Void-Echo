extends CharacterBody2D

var speed: float = 150.0
var player = null
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var die2: AudioStreamPlayer = $die

func _ready() -> void:
	animation_player.play("RESET")
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player:
		var dir = (player.global_position - global_position).normalized()
		velocity = dir * speed
		move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		queue_free()
		body.hate()
	pass # Replace with function body.

func die():
	die2.play()
	speed = 0
	animation_player.play("die")
