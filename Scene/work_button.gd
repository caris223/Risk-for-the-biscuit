extends Button
var is_cd = false
signal work_complete
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
func _ready() -> void:
	pressed.connect(_on_pressed)
func _on_pressed():
	work_complete.emit()
	audio_stream_player.play()
