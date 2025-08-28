extends Node2D
@onready var menu: Control = $Menu
@onready var roulette_machine: Node2D = $Roulette_machine

@onready var money = roulette_machine.money
func _ready() -> void:
	menu.restart.pressed.connect(_on_restart)
func _on_restart():
	money.value = 1000
	
	
