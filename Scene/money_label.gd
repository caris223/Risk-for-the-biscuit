extends RichTextLabel
signal money_changed
var value:int =0 :
	set(new_value):
		value = new_value
		text="$"+str(value)
		money_changed.emit()
	get():
		return value
