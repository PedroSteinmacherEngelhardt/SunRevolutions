extends Node2D
class_name Gun

@onready var main := get_tree().root
@onready var BULLET := load("res://bullet/bullet.tscn")
@onready var marker_2d: Marker2D = $Marker2D

@onready var gun_cooldown: Timer = $GunCooldown

func _physics_process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var mouse_dir = global_position.direction_to(mouse_pos)
	look_at(mouse_pos)
	
	if Input.is_action_pressed("click") and gun_cooldown.is_stopped():
		var instance: Bullet = BULLET.instantiate()
		instance.global_position = marker_2d.global_position
		instance.direction = mouse_dir
		main.add_child.call_deferred(instance)
		gun_cooldown.start()
