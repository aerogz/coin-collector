extends Control

func _ready() -> void:
	SignalBus.coin_collected.connect(coin_collected)

func _process(delta: float) -> void:
	pass
	
func coin_collected() -> void:
	%CoinLabel.text = "Coins: " + str(%GameManager.coins)
