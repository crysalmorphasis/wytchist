extends CharacterBody2D


var atk = 600
var def = 600
var cchance = 0.2
var cdmg = 1.2


var lvlnow = 0
var expown = 0
var maxexplv = 0


var spelldeck = 4


func _process(delta: float) -> void :
	Global.global_position = global_position
	$PaxHealth.value = (Global.hp / Global.maxhp) * 100
	if Global.hp < 0: hide()
	if Global.xp != 0 && Global.xp > 1000:
		$lvlUp.popup_centered()
		Global.xp = 0
