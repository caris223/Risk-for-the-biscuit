extends CanvasLayer
@onready var restart_button: Button = %Restart
@onready var label: RichTextLabel = %Label
signal restart

func show_message(message:String):
	label.text = message

func _ready() -> void:
	restart_button.pressed.connect(func(): restart.emit())
