extends StaticBody2D

@onready var polygon: Polygon2D = $Polygon2D
@onready var collision_polygon: CollisionPolygon2D = $CollisionPolygon2D
@onready var light_occluder: LightOccluder2D = $LightOccluder2D

func _ready() -> void:
	var definition := 60
	var base_radius := 600
	#var factor := remap(base_radius, MIN_BASE_RADIUS, MAX_BASE_RADIUS, 0.5, 2.0)
	#var noise_strength := 75.0 * factor
	
	var noise := FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = 10
	
	var points : Array[Vector2] = []
	
	for i in range(1, definition+1):
		var angle := TAU / definition * i
		#var noise_val = noise.get_noise_2d(cos(angle), sin(angle))
		#var radius =  base_radius + noise_val * noise_strength
		points.append(Vector2.from_angle(angle) * base_radius)
		
	polygon.polygon = points
	collision_polygon.polygon = points
	light_occluder.occluder.polygon = points
	
	polygon.texture_offset = Vector2(randf_range(0, 100), randf_range(0, 100))
