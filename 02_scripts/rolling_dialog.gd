class_name ResultsContainer
extends Control

const DIE_LABEL = preload("uid://q05dulyt3fpk")

@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var close_button: Button = $PanelContainer/MarginContainer/VBoxContainer/CloseButton
@onready var results_container: HFlowContainer = $PanelContainer/MarginContainer/VBoxContainer/ResultsContainer
@onready var result_value: Label = $PanelContainer/MarginContainer/VBoxContainer/ResultValue


func _ready() -> void:
	close_button.pressed.connect(func(): 
		GameManager.dice_results_shown.emit()
		self.visible = false
	)
	self.visible = false
	GameManager.dice_rolled.connect(show_result)


func show_result(result: DiePoolBase.Result) -> void:
	self.visible = true
	audio_player.pitch_scale = randf_range(0.7, 1.3)
	audio_player.play()
	for child in results_container.get_children():
		child.queue_free()
	for roll in result.rolls:
		var label := DIE_LABEL.instantiate()
		label.text = str(roll)
		results_container.add_child(label)
	result_value.text = "Result: %d" % result.result
