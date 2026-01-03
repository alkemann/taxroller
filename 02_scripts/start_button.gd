extends Button



func _on_pressed() -> void:
	%GameStartDialog.visible = false
	%GameStartDialog.process_mode = Node.PROCESS_MODE_DISABLED
