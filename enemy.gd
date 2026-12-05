extends CharacterBody2D

@export var speed := 100.0
@export var gravity := 980.0
@export var fly_up_speed := -600.0
var direction := -1.0
var is_defeated := false

func _physics_process(delta: float) -> void:
	if is_defeated:
		velocity.x = 0
		velocity.y = fly_up_speed
		move_and_slide()
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	if is_on_wall():
		direction *= -1.0

	velocity.x = direction * speed
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "StompArea" and not is_defeated:
		is_defeated = true
		$CollisionShape2D.set_deferred("disabled", true)
		$Area2D.set_deferred("monitoring", false)
		$Area2D.set_deferred("monitorable", false)
		await get_tree().create_timer(2.0).timeout
		queue_free()

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("player") and not is_defeated:
		var shape_owner = body.shape_find_owner(body_shape_index)
		var hit_shape = body.shape_owner_get_owner(shape_owner)
		
		if hit_shape.name == "CollisionShape2D2":
			pass
		else:
			body.set_deferred("global_position", Vector2.ZERO)
