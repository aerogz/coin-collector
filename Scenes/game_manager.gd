extends Node

var coins: int = 0

func _ready() -> void:
	SignalBus.coin_collected.connect(coin_collected)

func _process(delta: float) -> void:
	pass

func coin_collected() -> void:
	coins += 1
	if coins == 5:
			get_tree().change_scene_to_file("res://Scenes/UI/End/level_completed.tscn")
