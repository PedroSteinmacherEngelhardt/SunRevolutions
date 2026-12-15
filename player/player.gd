extends CharacterBody2D

const SPEED := 600.0
const JUMP_FORCE := 800.0
const GRAVITY := 3000.0       # per second (same as your 50 per frame at 60 FPS)
const DASH_FORCE := 1600.0
const DASH_FRICTION := 100.0  # how fast the dash fades

@onready var planet: StaticBody2D = $"../Planet"
@onready var sun: PointLight2D = $"../Sun"
@onready var sun_cast: RayCast2D = $SunCast

@onready var sun_icon: Sprite2D = $SunIcon

var vertical_speed := 0.0
var dash_velocity := Vector2.ZERO


func _physics_process(delta: float) -> void:
	var up := planet.global_position.direction_to(global_position)
	up_direction = up
	rotation = up.angle() + PI / 2

	apply_gravity(delta)
	handle_jump_and_dash()
	move(up)
	
	sun_cast.target_position = sun_cast.to_local(sun.global_position)
	sun_cast.force_raycast_update()
	sun_icon.visible = !sun_cast.is_colliding()


func apply_gravity(delta: float) -> void:
	if is_on_floor():
		vertical_speed = 0.0
		dash_velocity = Vector2.ZERO
	else:
		vertical_speed -= GRAVITY * delta
		dash_velocity = dash_velocity.move_toward(Vector2.ZERO, DASH_FRICTION * delta)


func handle_jump_and_dash() -> void:
	if not Input.is_action_just_pressed("jump"):
		return

	if is_on_floor():
		vertical_speed = JUMP_FORCE
	elif not dash_velocity:
		dash_velocity = global_position.direction_to(get_global_mouse_position()) * DASH_FORCE


func move(up: Vector2) -> void:
	var right := up.rotated(PI / 2)
	var dir := Input.get_axis("left", "right")

	velocity = right * dir * SPEED + up * vertical_speed + dash_velocity
	move_and_slide()
