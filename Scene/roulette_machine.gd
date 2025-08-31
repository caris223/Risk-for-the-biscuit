extends Node2D
@export var money_label: RichTextLabel 
signal event(event_type:int, amount:int)
signal message(new_message:String)

@onready var roulette_table: Control = $RouletteTable
@onready var roulette_wheel: Node2D = $RouletteWheel

enum {BET, ROLL, DETERMINE}
var state = BET

var bet_table:Dictionary
var result
func _ready() -> void:
	roulette_table.money = money_label
	roulette_table.message.connect(func(new_message):_show_message(new_message))
	money_label.value = 1000
	roulette_wheel.end_roll.connect(_on_roulette_end)
	roulette_wheel.start_roll.connect(_on_roulette_start)
	
func _on_roulette_start():
	roulette_table.set_disabled(true)
	bet_table = roulette_table.bet_table
	var active_bets = _get_active_bets(bet_table)
	print(active_bets)
	var total_bet_amount:int = 0
	for bet in active_bets:
		total_bet_amount += active_bets[bet]
	print("total bet amount: "+str(total_bet_amount))
	event.emit(DownBar.EVENT_ROLL_START, total_bet_amount)
func _on_roulette_end(new_result):
	result = int(new_result)
	print("result:"+str(result))
	update_roulette_result()
func _show_message(new_message:String):
	message.emit(new_message)

func _get_active_bets(all_bets: Dictionary) -> Dictionary:
	var active_bets = {} # 1. Create a new empty dictionary
	# 2. Loop through each key in the input dictionary
	for bet_type in all_bets:
		var bet_amount = all_bets[bet_type]
		# 3. Check if the value is not zero
		if bet_amount != 0:
			# 4. If it's not zero, add it to the new dictionary
			active_bets[bet_type] = bet_amount
	return active_bets # 5. Return the new dictionary
func reset():
	_reset_state()
func _reset_state():
	roulette_table.set_disabled(false)
	roulette_table.clear_bet_table()
	roulette_table.clear_credit_hold()
	
func update_roulette_result():
	var earned_money:int = 0
	var active_bets = _get_active_bets(bet_table)
	
	for bet_type in active_bets:
		var bet_amount = active_bets[bet_type]
		if bet_amount!=0:
			earned_money += caculate_bet_winnings(bet_type, bet_amount, result)
	money_label.value += earned_money
	print("earned_money:"+str(earned_money))
	event.emit(DownBar.EVENT_ROLL_COMPLETE, earned_money)
	# _show_message("money back: $"+str(earned_money))
	print("updated money:"+str(money_label.value))
	_reset_state()
func caculate_bet_winnings(bet_type: String, bet_amount: int, result: int) -> int:
	print("bet_type:"+str(bet_type))
	print("bet_amount:"+str(bet_amount))
	print("result:"+str(result))
	
	if bet_type.begins_with("single_"):
		# 从 "single_12" 这样的字符串中提取数字部分 "12"
		var number_str = bet_type.substr(7) 
		# 检查提取的部分是否为有效数字，并且是否与结果匹配
		if int(number_str) == result:
			return bet_amount * 36 

	# 定义红色数字，用于颜色判断
	var red_numbers = [1, 3, 5, 7, 9, 12, 14, 16, 18, 19, 21, 23, 25, 27, 30, 32, 34, 36]

	# 使用 match 语句处理所有其他固定名称的投注类型
	match bet_type:
		"row_3":
			if result in [1, 4, 7, 10, 13, 16, 19, 22, 25, 28, 31, 34]:
				return bet_amount * 3
		"row_2":
			if result in [2, 5, 8, 11, 14, 17, 20, 23, 26, 29, 32, 35]:
				return bet_amount * 3
		"row_1":
			if result in [3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36]:
				return bet_amount * 3
		

		"column_1": # 对应 1st Dozen (1-12)
			if result >= 1 and result <= 12:
				return bet_amount * 3
		"column_2": # 对应 2nd Dozen (13-24)
			if result >= 13 and result <= 24:
				return bet_amount * 3
		"column_3": # 对应 3rd Dozen (25-36)
			if result >= 25 and result <= 36:
				return bet_amount * 3

		# ----- 赔率 1:1 的投注 (返回2倍本金) -----
		"1To18": # 对应 Low (1-18)
			if result >= 1 and result <= 18:
				return bet_amount * 2
		"19To36": # 对应 High (19-36)
			if result >= 19 and result <= 36:
				return bet_amount * 2
		"even": # 偶数
			if result != 0 and result % 2 == 0:
				return bet_amount * 2
		"odd": # 奇数
			if result != 0 and result % 2 == 1:
				return bet_amount * 2
		"red": # 红色
			if result in red_numbers:
				return bet_amount * 2
		"black": # 黑色 (非0且不在红色数字列表中)
			if result != 0 and not result in red_numbers:
				return bet_amount * 2

	# 如果以上所有条件都不满足，说明这个投注没有赢，返回 0
	return 0
