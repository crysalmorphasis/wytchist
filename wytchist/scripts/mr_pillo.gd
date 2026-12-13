extends CharacterBody2D
var target: Vector2 = Global.global_position
var speed = 10
var atk = false
var hp = 100


func _ready() -> void :
	pass


func _process(delta: float) -> void :
	$pilloHP.value = hp
	if hp <= 0:
		queue_free()
		Global.xp += 50
	if !atk:
		$pillo_sprite.flip_h = target.x > global_position.x
		global_position = global_position.move_toward(target, speed)
	elif Global.hp > 0: $pillo_sprite.play("bite")

func _on_area_2d_area_entered(area: Area2D) -> void :
	atk = true

func _on_animation_looped() -> void :
	Global.hp -= 10

func takeDamage(dmg):
	hp -= dmg
