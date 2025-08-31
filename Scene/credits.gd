extends Node2D
@onready var camera_2d: Camera2D = $Camera2D
@onready var back_button: Button = %BackButton
const GAME_FILE = "res://Scene/game.tscn"
var is_move = true
func start_move():
	is_move = true
func reset():
	camera_2d.position.y = -150.0
	is_move = false
func _ready() -> void:
	back_button.pressed.connect(_on_back_button_pressed)
func _on_back_button_pressed():
	get_tree().change_scene_to_file(GAME_FILE)
func _physics_process(delta: float) -> void:
	if is_move:
		camera_2d.position.y+=delta*250
	if camera_2d.position.y >= 3900:
		is_move = false
