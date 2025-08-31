extends Node2D
@onready var roulette_wheel: Sprite2D = $RouletteWheel
@onready var button: Button = %Button
@onready var label: Label = %Label
@onready var roulette_sound: AudioStreamPlayer = $RouletteSound

signal end_roll(number:String)
signal start_roll
const roulette_array := ['00', '1', '13', '36', '24', '3', '15', '34', '22', '5',\
 '17', '32', '20', '7', '11', '30', '26', '9', '28', '0', '2', '14', '35',\
 '23', '4', '16', '33', '21', '6', '18', '31', '19', '8', '12', '29', '25',\
 '10', '27']
var is_spinning = false
var wheel_angel_velocity := 7.0
var wheel_angel_damp := 0.5
func _ready() -> void:
	button.pressed.connect(_spin_wheel)
	_show_result()

func _spin_wheel():
	start_roll.emit()
	roulette_wheel.rotation = fmod(roulette_wheel.rotation, 2*PI)
	wheel_angel_velocity = randf_range(5,20)
	roulette_sound.play()
	print(wheel_angel_velocity)
	button.disabled=true
	is_spinning = true

func _physics_process(delta: float) -> void:
	if is_spinning:
		if wheel_angel_velocity > 0.6:
			roulette_wheel.rotate(wheel_angel_velocity*delta)
			wheel_angel_velocity-= wheel_angel_damp*delta*wheel_angel_velocity
		else:
			_stop_spin_wheel()
			
func _stop_spin_wheel():
	wheel_angel_velocity = 0.0
	button.disabled=false
	_show_result()
	roulette_sound.stop()
	is_spinning = false
func _show_result() -> void:
	print("roulette_wheel.rotation:"+str(roulette_wheel.rotation))
	var rotation_mark = roulette_wheel.rotation/(2*PI)*38
	print("rotation_mark:" + str(rotation_mark))
	var discrete_index = int(round(rotation_mark))%38
	print("discrete_index:" + str(discrete_index))
	var result = roulette_array[discrete_index]
	label.text = result
	end_roll.emit(result)
