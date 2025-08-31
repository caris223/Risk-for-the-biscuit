class_name DownBar
extends Control
@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var text_timer: Timer = $TextTimer
@onready var emotion_timer: Timer = $EmotionTimer

@onready var face: RichTextLabel = $Face
enum {EMOTION_NORMAL, EMOTION_HAPPY, EMOTION_SAD, EMOTION_SURPRISED}
enum {EVENT_ROLL_START, EVENT_ROLL_COMPLETE}
var event_history = []
var emotion_text = {
	EMOTION_NORMAL:"( ·_·)",
	EMOTION_SURPRISED:"( o_o )",
	EMOTION_SAD:"( ;_ ; )",
	EMOTION_HAPPY:"b( ^_^)b"
}
var last_bet_amount:int = 0
func reset():
	event_history = []
	last_bet_amount = 0
	rich_text_label.text = "Work for money, make your bet and spin the wheel."
	face.text = emotion_text[EMOTION_NORMAL]
func input_event(event_type:int, amount:int=0):
	if event_type == EVENT_ROLL_START:
		last_bet_amount = amount
		if amount == 0:
			show_emotion(EMOTION_NORMAL)
			show_message("You didn't seems to put a bet...")
		elif 0 < amount and amount <= 500:
			show_emotion(EMOTION_HAPPY)
			show_message("Waiting for you...")
		elif 500 < amount and amount <= 2000:
			show_emotion(EMOTION_HAPPY)
			show_message("Quite a lot...")
		elif 2000 < amount and amount <= 5000:
			show_emotion(EMOTION_SURPRISED)
			show_message("!! You are really into it")
		elif 5000 < amount:
			show_emotion(EMOTION_SURPRISED)
			show_message("!!!! Are you crazy ??")
	elif event_type == EVENT_ROLL_COMPLETE:
		var net_income = amount - last_bet_amount
		if net_income <= -5000:
			show_emotion(EMOTION_SAD)
			show_message("...I feel pity of you.")
		elif -5000 < net_income and net_income <= -2000:
			show_emotion(EMOTION_SAD)
			show_message("...so sad for you...")
		elif -2000 < net_income and net_income <= -500:
			show_emotion(EMOTION_NORMAL)
			show_message("You lost...")
		elif -500 < net_income and net_income < 0:
			show_emotion(EMOTION_NORMAL)
			show_message("Lost a little, not much...")
		elif net_income == 0:
			show_emotion(EMOTION_NORMAL)
			show_message("You earn nothing from this bet.")
		elif 0 < net_income and net_income <= 500:
			show_emotion(EMOTION_NORMAL)
			show_message("Lucky shot.")
		elif 500 < net_income and net_income <= 2000:
			show_emotion(EMOTION_HAPPY)
			show_message("You earn a lot! I start to envy you...")
		elif 2000 < net_income and net_income <= 5000:
			show_emotion(EMOTION_SURPRISED)
			show_message("...Is this, for real???")
		elif 5000 < net_income:
			show_emotion(EMOTION_SURPRISED)
			show_message("!!!So much")
func show_emotion(new_emotion:int):
	face.text = emotion_text[new_emotion]
	emotion_timer.wait_time = 2.0
	emotion_timer.start()
	await emotion_timer.timeout
	face.text = emotion_text[EMOTION_NORMAL]

func show_message(message:String):
	rich_text_label.text = message
	text_timer.wait_time = 2.0
	text_timer.start()
	await text_timer.timeout
	rich_text_label.text = ""
