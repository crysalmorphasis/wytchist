extends Node2D
var lvl = 0

func spell():
	await get_tree().create_timer(6.0).timeout
	Global.hp = Global.maxhp
