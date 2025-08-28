extends RichTextLabel
var value:int =0 :
	set(new_value):
		value = new_value
		text="$"+str(value)
	get():
		return value
