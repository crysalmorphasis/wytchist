extends Node2D
var btimer = $hptimer.new()
var buff


func hp():
	btimer = Timer.new()
	btimer.start(30)
	buff = 1 * stat.atk
