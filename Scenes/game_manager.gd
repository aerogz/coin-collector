extends Node

var coins: int = 0

func _ready() -> void:
	SignalBus.coin_collected.connect(coin_collected)

func _process(delta: float) -> void:
	pass

func coin_collected() -> void:
	coins += 1
