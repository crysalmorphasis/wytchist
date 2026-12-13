extends Node2D
var lvl = 0

func spell():
	Global.hp = (0.2 * Global.maxhp)
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.takeDamage((Global.maxhp - Global.hp) * 0.5)
