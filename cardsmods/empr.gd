extends Node2D
var heal
var btimer = $emptrtimer.new()
var dbuff

func cleanse(): $Majarcana.cleanse()

func empr():
	heal = 1 * stat.hp
	cleanse()
	btimer = Timer.new()
	btimer.start(10)
	dbuff = 1 * stat.def
