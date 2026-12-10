extends LineEdit
#left here so i can remember to use signals at some point i'll need it
signal handedit
#test
var editing = is_editing():
	get:
		return is_editing()
	set(value):
		print("hello world")
		

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func submithand() -> void:
	if editing == true and Input.is_action_just_pressed("Enter"):
		print("hell world! x2")
