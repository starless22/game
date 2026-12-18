extends Control
signal character_background_entered(character_name: String)

var menu = null
var game_time = 0

@onready var background = $Background

var backgrounds = [
	preload("res://bg_1/Colterbg_1.png"),
	preload("res://bg_1/Colterbg_2.png"),
	preload("res://bg_1/Colterbg_3.png"),
	preload("res://bg_1/Colterbg_4.png"),
	preload("res://bg_1/Colterbg_5.png")
]

@onready var navigations = [
	$Background/Navigation_1,
	$Background/Navigation_2,
	$Background/Navigation_3,
	$Background/Navigation_4,
	$Background/Navigation_5
]

var current_background = 0
var dialogue_open = false

func _ready() -> void:
	change_background(0)


func change_background(index: int) -> void:
	if index < 0 or index >= backgrounds.size():
		return

	current_background = index
	background.texture = backgrounds[index]

	for i in range(navigations.size()):
		navigations[i].visible = (i == index)

	$Background/Characters_3.visible = (index == 2)
	$Background/Characters_4.visible = (index == 3)
	$Background/Characters_5.visible = (index == 4)
	
	match index:
		2: character_background_entered.emit("John")
		3: character_background_entered.emit("Charles")
		4: character_background_entered.emit("Dutch")

func _on_pause_button_button_down() -> void:
	if menu == null:
		menu = preload("res://scenes/menu.tscn").instantiate()
		add_child(menu)


func _on_timer_timeout() -> void:
	game_time += 1
	$Label.text = "Game time: " + str(game_time)


func _on_arrow_2_button_down() -> void:
	print("click!")
	change_background(4)

func _on_arrow_1_button_down() -> void:
	change_background(1)

func _on_arrow_3_button_down() -> void:
	change_background(3)

func _on_arrow_5_button_down() -> void:
	change_background(0)


func _on_arrow_4_button_down() -> void:
	change_background(2)


func _on_arrow_6_button_down() -> void:
	change_background(1)


func _on_arrow_7_button_down() -> void:
	change_background(0)


func _on_arrow_8_button_down() -> void:
	change_background(0)

func set_navigation_visibility(is_visible: bool) -> void:
	dialogue_open = not is_visible

	for i in range(navigations.size()):
		navigations[i].visible = (i == current_background and is_visible)
