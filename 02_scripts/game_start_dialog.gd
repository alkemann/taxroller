extends Control

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _on_start_button_pressed() -> void:
	%GameStartDialog.visible = false
	%GameStartDialog.process_mode = Node.PROCESS_MODE_DISABLED
	audio_stream_player.play(0.6)
