extends Node2D
var pillo = preload("res://scenes/mr_pillo.tscn")

func spawn():
	if (Global.hp > 0):
		var mr_pillo = pillo.instantiate()
		add_child(mr_pillo)
		mr_pillo.add_to_group("Enemies")
