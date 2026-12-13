extends Node
var lineedit = preload("res://scripts/line_edit.gd").new()
var activespells = lineedit.spellactive

func _ready() -> void:
	print(activespells)
	
func exec(): #get signal from hand
	print("executed")#debugger
	
