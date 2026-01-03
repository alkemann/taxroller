extends Label


func _ready() -> void:
	StateManager.gold_changed.connect(func(v): text = str(v))
	text = str(StateManager.gold)
