extends Area3D

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	rotate_y(8.0 * delta)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		SignalBus.coin_collected.emit()
		queue_free()
