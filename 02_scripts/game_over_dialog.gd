extends Control


@onready var retry_button: Button = %RetryButton
@onready var quit_button: Button = %QuitButton


func _ready() -> void:
	retry_button.pressed.connect(_on_retry_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)


func _on_retry_button_pressed() -> void:
	StateManager.new_game()
	%GameOverDialog.visible = false


func _on_quit_button_pressed() -> void:
	get_tree().quit()
