extends Node2D
var heal
var btimer = $stngth.new()
var dbuff
var buff

func cleanse(): $Majarcana.cleanse()

func stngth():
	heal = 1 * stat.hp
	cleanse()
	btimer = Timer.new()
	btimer.start(30)
	dbuff = 10 * stat.def
	buff = -1 * stat.atk
