extends Node2D
var lvl = 0

func spell():
	var hppoint = 0.5 * Global.maxhp
	if Global.hp >= (hppoint):
		for enemy in get_tree().get_nodes_in_group("Enemies"):
			enemy.takeDamage(30 * (0.5 * (Global.exp / 1000)))
	elif Global.hp < (hppoint):
		for enemy in get_tree().get_nodes_in_group("Enemies"):
			enemy.takeDamage(65 * (0.5 * (Global.exp / 1000)))
