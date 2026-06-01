extends Label

var seconds = 0


func _process(delta: float) -> void:
	if Global.restart >= 1:
		seconds = 0
func _on_game_timer_timeout() -> void:
	Global.time = seconds
	seconds += 1
	text = "Time : " + str(seconds)
