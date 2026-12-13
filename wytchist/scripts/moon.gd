extends Node2D
var lvl = 0

func spell():
	var hits = $Area2D.get_overlapping_bodies()
	for enemy in hits:
		enemy.takeDamage(100 * (0.5 * (Global.exp / 1000)))
