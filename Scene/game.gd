extends Node2D

@onready var menu: CanvasLayer = $Menu
@onready var roulette_machine: Node2D = $RouletteMachine
@onready var money: RichTextLabel = $MoneyLabel
@onready var work_button: Button = $WorkButton
@onready var set_button: Button = $SetButton
@onready var biscuit_seller: Control = $BiscuitSeller
@onready var info_bar: Control = %InfoBar
@onready var bgm_player: AudioStreamPlayer = $BGMPlayer

func _ready() -> void:
	set_button.pressed.connect(_on_set_button_pressed)
	menu.restart.connect(_on_restart)
	work_button.work_complete.connect(_on_work_completed)
	biscuit_seller.selled.connect(_on_biscuit_selled)
	roulette_machine.message.connect(_on_new_message)
	roulette_machine.event.connect(_on_new_event)
	money.money_changed.connect(_on_money_changed)
	_restart()
	menu.show()
func _on_new_event(event_type:int, amount:int):
	info_bar.input_event(event_type, amount)
	
func _on_money_changed():
	if money.value < 2000:
		bgm_player.pitch_scale = 1.0
	elif 2000 <= money.value and money.value <5000:
		bgm_player.pitch_scale = 1.41
	elif 5000 <= money.value:
		bgm_player.pitch_scale = 2.0
		
func _on_new_message(new_message:String):
	info_bar.show_message(new_message)
	pass
func _on_restart():
	_restart()
func _on_set_button_pressed():
	if menu.visible == false:
		menu.show()
	else:
		menu.hide()
func _on_succeed():
	menu.succeed()
	menu.show()

func _restart():
	money.value = 450
	menu.reset()
	info_bar.reset()
	menu.hide()

	biscuit_seller.show_message("")
	roulette_machine.reset()
	bgm_player.pitch_scale = 1.0
func _on_work_completed():
	money.value+=2
func _on_biscuit_selled():
	_on_succeed()
	
