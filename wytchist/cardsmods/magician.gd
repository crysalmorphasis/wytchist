extends Node2D
var aoe
var dmg
var btimer = $magtimer.new()
var buff

func magician(lv = 0): 
	aoe = 1.0
	dmg = 0.45 * stat.atk
	btimer.start(20)
	buff = 0.25 * stat.atk
	#probably need to implement re-checks here
