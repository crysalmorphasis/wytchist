extends Node2D
var lvl = 0

func spell():
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.takeDamage(20 * (0.5 * (Global.exp / 1000)))
