extends Control
signal selled
@export var money:RichTextLabel
@onready var buy_button: Button = $VBoxContainer/BuyButton
@onready var message: Label = $VBoxContainer/Message

func _ready() -> void:
	buy_button.pressed.connect(_on_buy_button_pressed)
func show_message(new_message:String):
	message.text = new_message
func _on_buy_button_pressed() -> void:
	if money.value < 10000:
		message.text = "Insufficient cash"
	else:
		message.text = "Payment successful"
		selled.emit()
