extends CanvasLayer
@onready var restart_button: Button = %RestartButton
@onready var back_button: Button = %BackButton
@onready var label: RichTextLabel = %Label
@onready var success_screen: Node2D = %SuccessScreen
@onready var info: RichTextLabel = %Info
@onready var v_box_container: VBoxContainer = $Control/VBoxContainer


signal restart
func reset():
	show_message("Buy the $10000 🍪 to win")
	success_screen.toggle_emit(false)
	info.show()
func show_message(message:String):
	label.text = message

func succeed():
	show_message("（≧∇≦） You Win the 🍪!")
	success_screen.toggle_emit(true)
	info.hide()
	var credit_list_button = Button.new()
	credit_list_button.text = "credits"
	credit_list_button.add_theme_font_size_override("font_size", 48)
	v_box_container.add_child(credit_list_button)
	credit_list_button.pressed.connect(func():
		get_tree().change_scene_to_file("res://Scene/credits.tscn")
		)
func _ready() -> void:
	restart_button.pressed.connect(func(): restart.emit())
	back_button.pressed.connect(func(): hide())
	success_screen.toggle_emit(false)
