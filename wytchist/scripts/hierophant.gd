extends Node2D
var lvl = 0

func spell():
	await get_tree().create_timer(1.0).timeout
	Global.hp += (0.3 * Global.hp)
	await get_tree().create_timer(1.0).timeout
	Global.hp += (0.25 * Global.hp)
