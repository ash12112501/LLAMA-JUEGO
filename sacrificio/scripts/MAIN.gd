extends Node2D

onready var player = $Player
onready var energy_bar = $CanvasLayer/EnergyBar
onready var score_label = $CanvasLayer/ScoreLabel
onready var gameover_label = $CanvasLayer/GameOverLabel

var score: int = 0

func _ready():
    player.connect("helped_friend", Callable(self, "_on_player_helped_friend"))
    player.connect("energy_changed", Callable(self, "_on_player_energy_changed"))
    player.connect("died", Callable(self, "_on_player_died"))
    energy_bar.max_value = player.max_energy
    energy_bar.value = player.energy
    _update_ui()

func _on_player_helped_friend(points):
    score += points
    _update_ui()

func _on_player_energy_changed(new_energy):
    energy_bar.value = new_energy

func _on_player_died():
    _game_over()

func _update_ui():
    score_label.text = "Puntos: %d" % score

func _game_over():
    gameover_label.visible = true
    get_tree().paused = true

func _input(event):
    if event.is_action_pressed("restart"):
        get_tree().paused = false
        get_tree().reload_current_scene()
