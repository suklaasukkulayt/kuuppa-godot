extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var shape2: CollisionShape2D = $CollisionShape2D2
@onready var shape2_offset_x: float = shape2.position.x

const SPEED = 300.0
const JUMP_VELOCITY = -500.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("reset"):
		global_position = Vector2(10, -90)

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

	move_and_slide()
