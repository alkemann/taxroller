extends Label

func _ready() -> void:
	StateManager.tax_changed.connect(func(v): text = str(v))
	text = str(StateManager.tax)
