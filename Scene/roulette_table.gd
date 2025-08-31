extends Control
@export var money:RichTextLabel
signal message(new_message:String)

@onready var bet_sound_player: AudioStreamPlayer = $BetSoundPlayer
@onready var credit_bought_sound_player: AudioStreamPlayer = $CreditBoughtSoundPlayer

@onready var single_3: Button = %Single3
@onready var single_6: Button = %Single6
@onready var single_9: Button = %Single9
@onready var single_12: Button = %Single12
@onready var single_15: Button = %Single15
@onready var single_18: Button = %Single18
@onready var single_21: Button = %Single21
@onready var single_24: Button = %Single24
@onready var single_27: Button = %Single27
@onready var single_30: Button = %Single30
@onready var single_33: Button = %Single33
@onready var single_36: Button = %Single36
@onready var single_2: Button = %Single2
@onready var single_5: Button = %Single5
@onready var single_8: Button = %Single8
@onready var single_11: Button = %Single11
@onready var single_14: Button = %Single14
@onready var single_17: Button = %Single17
@onready var single_20: Button = %Single20
@onready var single_23: Button = %Single23
@onready var single_26: Button = %Single26
@onready var single_29: Button = %Single29
@onready var single_32: Button = %Single32
@onready var single_35: Button = %Single35
@onready var single_1: Button = %Single1
@onready var single_4: Button = %Single4
@onready var single_7: Button = %Single7
@onready var single_10: Button = %Single10
@onready var single_13: Button = %Single13
@onready var single_16: Button = %Single16
@onready var single_19: Button = %Single19
@onready var single_22: Button = %Single22
@onready var single_25: Button = %Single25
@onready var single_28: Button = %Single28
@onready var single_31: Button = %Single31
@onready var single_34: Button = %Single34
@onready var row_1: Button = %Row1
@onready var row_2: Button = %Row2
@onready var row_3: Button = %Row3
@onready var column_1: Button = %Column1
@onready var _1_to_18: Button = %"1To18"
@onready var even: Button = %EVEN
@onready var column_2: Button = %Column2
@onready var red: Button = %RED
@onready var black: Button = %BLACK
@onready var column_3: Button = %Column3
@onready var odd: Button = %ODD
@onready var _19_to_36: Button = %"19To36"
@onready var reset_button: Button = %ResetButton

@onready var bet_buttons_array = [
	single_1, single_2, single_3, single_4, single_5, single_6,
	single_7, single_8, single_9, single_10, single_11, single_12,
	single_13, single_14, single_15, single_16, single_17, single_18,
	single_19, single_20, single_21, single_22, single_23, single_24,
	single_25, single_26, single_27, single_28, single_29, single_30,
	single_31, single_32, single_33, single_34, single_35, single_36,
	row_1, row_2, row_3,
	column_1, column_2, column_3,
	_1_to_18, _19_to_36,
	even, odd,
	red, black
]
func show_message(new_message:String):
	message.emit(new_message)
const bet_buttons_str = {
	"single_1": "1", "single_2": "2", "single_3": "3", 
	"single_4": "4", "single_5": "5", "single_6": "6",
	"single_7": "7", "single_8": "8", "single_9": "9",
	"single_10": "10", "single_11": "11", "single_12": "12",
	"single_13": "13", "single_14": "14", "single_15": "15",
	"single_16": "16", "single_17": "17", "single_18": "18",
	"single_19": "19", "single_20": "20", "single_21": "21",
	"single_22": "22", "single_23": "23", "single_24": "24",
	"single_25": "25", "single_26": "26", "single_27": "27",
	"single_28": "28", "single_29": "29", "single_30": "30",
	"single_31": "31", "single_32": "32", "single_33": "33",
	"single_34": "34", "single_35": "35", "single_36": "36",
	"row_1": "2TO1", "row_2": "2TO1", "row_3": "2TO1",
	"column_1": "1ST12", "column_2": "2ND12", "column_3": "3RD12",
	"1To18": "1TO18", "19To36": "19TO36",
	"even": "EVEN", "odd": "ODD",
	"red": "RED", "black": "BLACK"
}
@onready var bet_buttons = {
	"single_1": single_1, "single_2": single_2, "single_3": single_3,
	"single_4": single_4, "single_5": single_5, "single_6": single_6,
	"single_7": single_7, "single_8": single_8, "single_9": single_9,
	"single_10": single_10, "single_11": single_11, "single_12": single_12,
	"single_13": single_13, "single_14": single_14, "single_15": single_15,
	"single_16": single_16, "single_17": single_17, "single_18": single_18,
	"single_19": single_19, "single_20": single_20, "single_21": single_21,
	"single_22": single_22, "single_23": single_23, "single_24": single_24,
	"single_25": single_25, "single_26": single_26, "single_27": single_27,
	"single_28": single_28, "single_29": single_29, "single_30": single_30,
	"single_31": single_31, "single_32": single_32, "single_33": single_33,
	"single_34": single_34, "single_35": single_35, "single_36": single_36,
	"row_1": row_1, "row_2": row_2, "row_3": row_3,
	"column_1": column_1, "column_2": column_2, "column_3": column_3,
	"1To18": _1_to_18, "19To36": _19_to_36,
	"even": even, "odd": odd,
	"red": red, "black": black
}
@onready var credit_100: Button = %Credit100
@onready var credit_500: Button = %Credit500
@onready var credit_1000: Button = %Credit1000
@onready var credit_2000: Button = %Credit2000
@onready var credit_5000: Button = %Credit5000

enum {CREDIT_NULL, CREDIT_100,CREDIT_500,CREDIT_1000,CREDIT_2000,CREDIT_5000}
var credit_hold := CREDIT_NULL
const minimum_bet = {
	"single_3": 100,
	"single_6": 100,
	"single_9": 100,
	"single_12": 100,
	"single_15": 100,
	"single_18": 100,
	"single_21": 100,
	"single_24": 100,
	"single_27": 100,
	"single_30": 100,
	"single_33": 100,
	"single_36": 100,
	"single_2": 100,
	"single_5": 100,
	"single_8": 100,
	"single_11": 100,
	"single_14": 100,
	"single_17": 100,
	"single_20": 100,
	"single_23": 100,
	"single_26": 100,
	"single_29": 100,
	"single_32": 100,
	"single_35": 100,
	"single_1": 100,
	"single_4": 100,
	"single_7": 100,
	"single_10": 100,
	"single_13": 100,
	"single_16": 100,
	"single_19": 100,
	"single_22": 100,
	"single_25": 100,
	"single_28": 100,
	"single_31": 100,
	"single_34": 100,
	"row_1": 500,
	"row_2": 500,
	"row_3": 500,
	"column_1": 500,
	"1To18": 500,
	"even": 500,
	"column_2": 500,
	"red": 500,
	"black": 500,
	"column_3": 500,
	"odd": 500,
	"19To36": 500,
}

var bet_table = {
	"single_3": 0,
	"single_6": 0,
	"single_9": 0,
	"single_12": 0,
	"single_15": 0,
	"single_18": 0,
	"single_21": 0,
	"single_24": 0,
	"single_27": 0,
	"single_30": 0,
	"single_33": 0,
	"single_36": 0,
	"single_2": 0,
	"single_5": 0,
	"single_8": 0,
	"single_11": 0,
	"single_14": 0,
	"single_17": 0,
	"single_20": 0,
	"single_23": 0,
	"single_26": 0,
	"single_29": 0,
	"single_32": 0,
	"single_35": 0,
	"single_1": 0,
	"single_4": 0,
	"single_7": 0,
	"single_10": 0,
	"single_13": 0,
	"single_16": 0,
	"single_19": 0,
	"single_22": 0,
	"single_25": 0,
	"single_28": 0,
	"single_31": 0,
	"single_34": 0,
	"row_1": 0,
	"row_2": 0,
	"row_3": 0,
	"column_1": 0,
	"1To18": 0,
	"even": 0,
	"column_2": 0,
	"red": 0,
	"black": 0,
	"column_3": 0,
	"odd": 0,
	"19To36": 0,
}

func clear_bet_table():
	for bet_type in bet_table:
		bet_table[bet_type] = 0
		bet_buttons[bet_type].text = bet_buttons_str[bet_type]
func clear_credit_hold():
	credit_hold = CREDIT_NULL
func reset_credit_hold():
	var credit_value:int = 0
	match credit_hold:
		CREDIT_100: credit_value = 100
		CREDIT_500: credit_value = 500
		CREDIT_1000: credit_value = 1000
		CREDIT_2000: credit_value = 2000
		CREDIT_5000: credit_value = 5000
	money.value += credit_value
	credit_hold = CREDIT_NULL
func reset_credit_set():
	for bet_type in bet_table:
		if bet_table[bet_type]!=0:
			money.value += bet_table[bet_type]
			bet_table[bet_type]=0
			bet_buttons[bet_type].text = bet_buttons_str[bet_type]

func _on_reset_button_pressed():
	reset_credit_hold()
	reset_credit_set()

func _ready() -> void:
	credit_100.pressed.connect(_on_credit_100_pressed)
	credit_500.pressed.connect(_on_credit_500_pressed)
	credit_1000.pressed.connect(_on_credit_1000_pressed)
	credit_2000.pressed.connect(_on_credit_2000_pressed)
	credit_5000.pressed.connect(_on_credit_5000_pressed)
	reset_button.pressed.connect(_on_reset_button_pressed)

	# Group all betting buttons and their string names into a dictionary


	# Loop through the dictionary to connect each button's 'pressed' signal
	for button_name in bet_buttons:
		var button_node = bet_buttons[button_name]
		# The .bind() method passes the button_name string to the function
		button_node.pressed.connect(_on_bet_button_pressed.bind(button_name))
	
func _on_credit_100_pressed():
	reset_credit_hold()
	print("credit_100_pressed")
	print(money.value)
	if money.value>=100:
		money.value-=100
		credit_hold = CREDIT_100
		credit_bought_sound_player.play()
	
func _on_credit_500_pressed():
	reset_credit_hold()
	if money.value>=500:
		money.value-=500
		credit_hold = CREDIT_500
		credit_bought_sound_player.play()
func _on_credit_1000_pressed():
	reset_credit_hold()
	if money.value>=1000:
		money.value-=1000
		credit_hold = CREDIT_1000
		credit_bought_sound_player.play()
func _on_credit_2000_pressed():
	reset_credit_hold()
	print("credit_hold:",str(credit_hold))
	if money.value>=2000:
		money.value-=2000
		credit_hold = CREDIT_2000
		credit_bought_sound_player.play()
func _on_credit_5000_pressed():
	reset_credit_hold()
	print("credit_hold:",str(credit_hold))
	if money.value>=5000:
		money.value-=5000
		credit_hold = CREDIT_5000
		credit_bought_sound_player.play()
func set_disabled(disabled:bool):
	for button in bet_buttons_array:
		button.disabled = disabled
	reset_button.disabled = disabled
		
# This single function handles a press from any bet button.
func _on_bet_button_pressed(button_name: String):
	# Step 1: Check if a credit chip has been selected. If not, do nothing.
	if credit_hold == CREDIT_NULL:
		print("No credit selected. Please select a credit amount to bet.")
		return

	# Step 2: Convert the 'credit_hold' enum into an integer value.
	var credit_value = 0
	match credit_hold:
		CREDIT_100: credit_value = 100
		CREDIT_500: credit_value = 500
		CREDIT_1000: credit_value = 1000
		CREDIT_2000: credit_value = 2000
		CREDIT_5000: credit_value = 5000

	# Step 3: Get the minimum required bet for the pressed button.
	var min_bet_required = minimum_bet[button_name]

	# Step 4: Compare the selected credit with the minimum requirement.
	if credit_value >= min_bet_required:
		# If the bet is valid, add the credit value to the bet_table.
		bet_table[button_name] += credit_value
		bet_buttons[button_name].text = "🪙"
		credit_hold = CREDIT_NULL
		bet_sound_player.play()
		show_message("Bet of %d placed on '%s'. New total for this bet: %d" % [credit_value, button_name, bet_table[button_name]])
	else:
		show_message("the minimum bet for '%s' is %d." % [button_name, min_bet_required])
