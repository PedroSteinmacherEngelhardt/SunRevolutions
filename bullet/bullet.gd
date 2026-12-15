extends Area2D
class_name Bullet

@export var SPEED = 1800

var direction = Vector2.ZERO


func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta


func _on_body_entered(body: Node2D) -> void:
	queue_free()


func _on_life_timer_timeout() -> void:
	queue_free()
