extends Label
@export var player: CharacterBody2D

func _process(_delta: float) -> void:
	if player != null and player.SPEED < 400:
		text = ""
	else:
		text = "Sprinting"
