extends WorldEnvironment

func _ready() -> void:
	environment.sdfgi_enabled = true
	environment.ssao_enabled = true
	environment.ssil_enabled = true

func _process(delta: float) -> void:
	pass
