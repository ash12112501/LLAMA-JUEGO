extends Node2D

@export var speed: float = 200.0
@onready var sprite: Sprite2D = $Sprite
@onready var area: Area2D = $Area2D

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

	if input_vector != Vector2.ZERO:
		input_vector = input_vector.normalized()
		position += input_vector * speed * delta
