extends Timer
@onready var spawners: Array[Node] = [$PilloSpawner, $PilloSpawner2, $PilloSpawner3, $PilloSpawner4, $PilloSpawner5, $PilloSpawner6, $PilloSpawner7]
var max_t: float = 3
var min_t: float = 1
var wave = 0

func _on_timeout() -> void :
	wait_time = randi_range(min_t, max_t)
	for i in range(randi_range(1, 7)):
		spawners[randi_range(0, 6)].spawn()
	wave += 1
	if (wave % 5 == 0):
		min_t = min_t * 0.5
		max_t = max_t * 0.5
