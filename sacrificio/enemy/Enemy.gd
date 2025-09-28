extends Area2D

@export var speed = 150

signal passed
signal hit_player

func _process(delta):
    position.y += speed * delta
    if position.y > 600: # sale de la pantalla
        emit_signal("passed")
        queue_free()

func _on_body_entered(body):
    if body.name == "Player":
        emit_signal("hit_player")
        queue_free()
