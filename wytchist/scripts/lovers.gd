extends Node2D
var lvl = 0

func spell():
	Global.maxhp += Global.maxhp
	await get_tree().create_timer(5.0).timeout
	Global.maxhp += (Global.maxhp * 0.5)
