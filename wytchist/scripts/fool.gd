extends Node2D
var lvl = 1
var card = load("res://assets/cards/fool_major.png")

func spell():
	var hits = $Area2D.get_overlapping_bodies()
	for enemy in hits:
		enemy.takeDamage(75)
