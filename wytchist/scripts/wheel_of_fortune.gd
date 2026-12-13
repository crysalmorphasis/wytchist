extends Node2D
var lvl = 0

func spell():
	var randomdmg = randi_range(1, 9999)
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.takeDamage(randomdmg)
