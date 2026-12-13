extends Node2D
var lvl = 0

func spell():
	Global.maxhp = (1.2 * Global.maxhp)
	await get_tree().create_timer(0.5).timeout
	Global.hp = (0.8 * Global.hp)
	await get_tree().create_timer(0.5).timeout
	Global.hp = (0.8 * Global.hp)
	await get_tree().create_timer(0.5).timeout
	Global.hp = (0.8 * Global.hp)
