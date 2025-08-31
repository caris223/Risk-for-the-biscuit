extends AudioStreamPlayer
const BGM1 = preload("res://assets/music/PitcherPerfectTheme_Loopable.ogg")
func _ready() -> void:
	finished.connect(_on_finished)
func _on_finished():
	play()
