extends Node2D

@export var speed: float = 100.0
onready var player = null

func _ready():
	add_to_group("enemy")
	player = get_parent().get_node_or_null("Player")

func _process(delta):
	if not player:
		player = get_parent().get_node_or_null("Player")
		if not player:
			return
	var dir = player.global_position - global_position
	if dir.length() > 8:
		global_position += dir.normalized() * speed * delta
