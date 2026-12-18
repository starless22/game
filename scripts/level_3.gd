extends Control
signal character_background_entered(character_name: String)

var menu = null
var game_time = 0

@onready var background = $Background

var backgrounds = [
	preload("res://bg_3/Clemensbg_1.png"),
	preload("res://bg_3/Clemensbg_2.png"),
	preload("res://bg_3/Clemensbg_3.png"),
	preload("res://bg_3/Clemensbg_4.png")
]

@onready var navigations = [
	$Background/Navigation_1,
	$Background/Navigation_2,
	$Background/Navigation_3,
	$Background/Navigation_4,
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

	$Background/Characters_1.visible = (
		index == 0 and not DialogueTracker.is_talk_completed("Sean")
	)

	$Background/Characters_2.visible = (
		index == 1 and not DialogueTracker.is_talk_completed("Sadie")
	)

	$Background/Characters_3.visible = (
		index == 2 and not DialogueTracker.is_talk_completed("Tilly")
	)

	$Background/Characters_4.visible = (
		index == 3 and not DialogueTracker.is_talk_completed("Dutch")
	)
		
	match index:
		0:
			if not DialogueTracker.is_talk_completed("Sean"):
				character_background_entered.emit("Sean")
		1:
			if not DialogueTracker.is_talk_completed("Sadie"):
				character_background_entered.emit("Sadie")
		2:
			if not DialogueTracker.is_talk_completed("Tilly"):
				character_background_entered.emit("Tilly")
		3:
			if not DialogueTracker.is_talk_completed("Dutch"):
				character_background_entered.emit("Dutch")

func _on_pause_button_button_down() -> void:
	if menu == null:
		menu = preload("res://scenes/menu.tscn").instantiate()
		add_child(menu)


func _on_timer_timeout() -> void:
	game_time += 1
	$Label.text = "Game time: " + str(game_time)


func _on_arrow_2_button_down() -> void:
	print("click!")
	change_background(1)

func _on_arrow_1_button_down() -> void:
	change_background(3)

func _on_arrow_3_button_down() -> void:
	change_background(0)

func _on_arrow_5_button_down() -> void:
	change_background(1)


func _on_arrow_4_button_down() -> void:
	change_background(2)


func _on_arrow_6_button_down() -> void:
	change_background(0)


func set_navigation_visibility(is_visible: bool) -> void:
	dialogue_open = not is_visible

	for i in range(navigations.size()):
		navigations[i].visible = (i == current_background and is_visible)
