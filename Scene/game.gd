extends Node2D
@onready var menu: CanvasLayer = $Menu
@onready var roulette_machine: Node2D = $RouletteMachine
@onready var money: RichTextLabel = $MoneyLabel
@onready var work_button: Button = $WorkButton
@onready var set_button: Button = $SetButton
@onready var biscuit_seller: Control = $BiscuitSeller

func _ready() -> void:
	set_button.pressed.connect(_on_set_button_pressed)
	menu.restart.connect(_on_restart)
	work_button.pressed.connect(_on_work_button_pressed)
	biscuit_seller.selled.connect(_on_biscuit_selled)
	_restart()
	menu.show()
func _on_restart():
	_restart()
func _on_set_button_pressed():
	if menu.visible == false:
		menu.show()
	else:
		menu.hide()
func _on_succeed():
	menu.show_message("You Win the 🍪!")
	menu.show()
func _restart():
	money.value = 1000
	menu.hide()
	menu.show_message("Buy the $10000 🍪 to win")
	biscuit_seller.show_message("")
	roulette_machine.reset()
func _on_work_button_pressed():
	money.value+=2
func _on_biscuit_selled():
	_on_succeed()
	
