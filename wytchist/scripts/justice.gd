extends Node2D
var lvl = 0

func spell():
	var karma
	if Global.hp < Global.maxhp:
		karma += (Global.maxhp - Global.hp)
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.takeDamage(karma)
