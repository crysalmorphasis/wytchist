extends LineEdit
#test
var hand
var handsegm = 0
var modc = 1
var modcon = ""
var mod = []
var spella = []
var spellactive = []
var spell = ""
signal execute(spellactive, mod)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_text_submitted(_new_text: String) -> void:
	handcheck()

func handcheck() -> void:
	print("hello world! handcheck ed")
	select()
	hand = get_selected_text()
	clear()
	parser()

func parser() -> void: #func to call to parse hand
	print(hand) #debugger
	var parsedhand = hand.split("-", false) #splits hand into segments
	print(parsedhand)
	var cardsplayed = parsedhand.size() #keeps track of hand array
	if cardsplayed > 3 and stat.crdplayup == false: #checks for lvrs/wrld/etc
		hand = " "
	else:
		for x in range(cardsplayed): #count amt of spells played
			# parsedhand[handsegm] keep track of which segment in hand
			if handsegm < cardsplayed:
				spella = parsedhand[handsegm].split(" ", false)
				spell = spella[0]
				spellactive.append(spell)
				for y in range(spella.size() - 1):
					modcon = spella[modc]
					mod.append(modcon)
					modc += 1
					if modc == spella.size():
						modc = 1
						print(spella)
						break
				handsegm += 1
			elif handsegm == cardsplayed:
				handsegm = 0
				break
	print(mod)
	print(spellactive)

	exec() #executes spell

func exec() -> void: #executes spell (funcy edition)
	var spelldeck = $"/root/Spelldeck"
	spelldeck.exec()
	print("hello world! exec ed")
	
