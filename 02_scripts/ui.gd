class_name UI
extends CanvasLayer


const DIE_LABEL = preload("uid://q05dulyt3fpk")

@onready var roll_button: Button = %RollButton
@onready var shop_button: Button = %ShopButton
@onready var die_pool: GridContainer = %DiePoolContainer
@onready var shop_pool: HFlowContainer = %ShopPoolContainer
@onready var game_over_dialog: Control = %GameOverDialog
@onready var you_win_dialog: Control = %YouWinDialog


func _ready() -> void:
	roll_button.pressed.connect(_on_roll_button_pressed)
	shop_button.pressed.connect(_on_shop_button_pressed)
	_render_dice_in_grid(StateManager.pool)
	StateManager.pool_changed.connect(_render_dice_in_grid)
	_render_dice_in_shop(StateManager.shop)
	StateManager.shop_changed.connect(_render_dice_in_shop)
	StateManager.game_is_over.connect(func(): game_over_dialog.visible = true)
	StateManager.game_is_wun.connect(func(): you_win_dialog.visible = true)
	%GameStartDialog.visible = true


func _on_roll_button_pressed() -> void:
	GameManager.roll_for_money()


func _on_shop_button_pressed() -> void:
	GameManager.roll_for_shop()


func _render_dice_in_grid(pool:  DiePoolBase) -> void:
	for child in die_pool.get_children():
		child.queue_free()
	for die:DieBase in pool.dice:
		var die_grid := GridContainer.new()
		die_grid.theme_type_variation = "DieGrid"
		die_grid.columns = 4 if die.sides.size() > 6 else 2
		for side:int in die.sides:
			var l := DIE_LABEL.instantiate()
			l.text = str(side)
			die_grid.add_child(l)
		die_pool.add_child(die_grid)


func _render_dice_in_shop(dice: Array[DieBase]) -> void:
	for child in shop_pool.get_children():
		child.queue_free()
	for ind:int in dice.size():
		var die: DieBase = dice[ind]
		var panel := PanelContainer.new()
		var die_grid := GridContainer.new()
		die_grid.theme_type_variation = "DieGrid"
		die_grid.columns = 4 if die.sides.size() > 6 else 2
		for side:int in die.sides:
			var l := DIE_LABEL.instantiate()
			l.text = str(side)
			die_grid.add_child(l)
		panel.add_child(die_grid)
		var button := Button.new()
		button.text = "Buy"
		panel.add_child(button)
		shop_pool.add_child(panel)
		button.pressed.connect(func(): GameManager.die_in_shop_requested.emit(ind, panel))
