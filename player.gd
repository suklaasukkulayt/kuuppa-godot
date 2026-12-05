extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var shape2: CollisionShape2D = $CollisionShape2D2
@onready var shape2_offset_x: float = shape2.position.x
var hold_time: float = 0.0
var SPEED = 300.0
const JUMP_VELOCITY = -500.0
const MAX_JUMP = 0.25
var jump_power_text = 0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_pressed("jump") and is_on_floor():
		hold_time += delta
		hold_time = min(hold_time, MAX_JUMP)
		var jump_power = clamp(hold_time, 0.18, MAX_JUMP)
		jump_power_text = jump_power
		if jump_power == MAX_JUMP:
			velocity.y = JUMP_VELOCITY * jump_power * 4
		
	if Input.is_action_just_released("jump"):
		var jump_power = clamp(hold_time, 0.18, MAX_JUMP)
		
		if is_on_floor() and hold_time > 0.0:
			velocity.y = JUMP_VELOCITY * jump_power * 4
		hold_time = 0.0
		jump_power_text = 0.00
	
	if Input.is_action_just_pressed("reset"):
		global_position = Vector2(0, 0)

	if Input.is_action_pressed("run"):
		SPEED = 400
	if Input.is_action_just_released("run"):
		SPEED = 300

	var direction := Input.get_axis("left", "right")
	if direction > 0:
		sprite.flip_h = false
		shape2.position.x = abs(shape2_offset_x)
	elif direction < 0:
		sprite.flip_h = true
		shape2.position.x = -abs(shape2_offset_x)

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
	if global_position.y > 550:
		global_position = Vector2(0, 0)

	move_and_slide()	
