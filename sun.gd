extends PointLight2D

var radius = 1000
var angle = 180

func _physics_process(delta: float) -> void:
	var pos = Vector2(cos(angle),sin(angle)) * radius
	global_position = pos
	
	angle += delta
