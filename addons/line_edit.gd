extends LineEdit
#left here so i can remember to use signals at some point i'll need it
signal handsubmitted
#test
var hand
var handsegm = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	handcheck()
	pass

func handcheck() -> void: #func called in _process a crap ton to check for hand submits
	if is_editing() == true and Input.is_action_just_pressed("Enter"):
		print("hello world! handcheck ed")
		select()
		hand = get_selected_text()
		clear()
		handsubmitted.emit()
		parser()

func parser() -> void: #func to call to parse hand
	print(hand) #debugger
	var parsedhand = hand.split(" ", false)
	var cardsplayed = parsedhand.get_slice_count(" ", false)
	if cardsplayed > 3 and lvrs == false:
		
	for x in range(cardsplayed):
		parsedhand[handsegm] 
		if handsegm == cardsplayed:
			break
	var modsegment = hand.split("-", false)
