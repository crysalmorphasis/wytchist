extends Node2D
var lvl = 0

func spell():
	Global.maxhp += (0.25 * Global.maxhp)
	var hits = $Area2D.get_overlapping_bodies
	for enemy in hits:
		enemy.takeDamage(40 * (0.5 * (Global.exp / 1000)))
