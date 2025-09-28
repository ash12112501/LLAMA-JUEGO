extends Node2D

@onready var player = $Player
@onready var energy_bar = $CanvasLayer/EnergyBar
@onready var score_label = $CanvasLayer/ScoreLabel
@onready var gameover_label = $CanvasLayer/GameOverLabel

var score: int = 0
var game_over: bool = false

func _ready():
    gameover_label.visible = false
    score_label.text = "Score: 0"
    energy_bar.value = 100
    $EnemyTimer.start()

func _process(delta):
    if game_over and Input.is_action_just_pressed("ui_accept"):
        get_tree().reload_current_scene()

func _on_EnemyTimer_timeout():
    var enemy_scene = preload("res://enemy/Enemy.tscn")
    var enemy = enemy_scene.instantiate()
    enemy.position = Vector2(randi_range(50, 750), -20)
    add_child(enemy)
    enemy.connect("passed", Callable(self, "_on_enemy_passed"))
    enemy.connect("hit_player", Callable(self, "_on_enemy_hit_player"))

func _on_enemy_passed():
    if not game_over:
        score += 1
        score_label.text = "Score: %d" % score

func _on_enemy_hit_player():
    if not game_over:
        energy_bar.value -= 20
        if energy_bar.value <= 0:
            _game_over()

func _game_over():
    game_over = true
    gameover_label.visible = true
    $EnemyTimer.stop()
    for child in get_children():
        if child.name.begins_with("Enemy"):
            child.queue_free()
