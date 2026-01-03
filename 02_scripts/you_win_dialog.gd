extends Control

@onready var retry_button: Button = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer2/RetryButton
@onready var quit_button: Button = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer2/QuitButton
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _ready() -> void:
	retry_button.pressed.connect(_on_retry_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)
	visibility_changed.connect(_on_visibility_changed)


func _on_visibility_changed() -> void:
	if visible:
		audio_stream_player.play()


func _on_retry_button_pressed() -> void:
	StateManager.new_game()
	%GameOverDialog.visible = false


func _on_quit_button_pressed() -> void:
	get_tree().quit()
