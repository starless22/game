extends Control
signal character_background_entered(character_name: String)

var menu = null
var game_time = 0

@onready var background = $Background
@onready var object_popup = $ObjectPopup

var backgrounds = [
	preload("res://bg_2/Horseshoebg_1.png"),
	preload("res://bg_2/Horseshoebg_2.png"),
	preload("res://bg_2/Horseshoebg_3.png"),
	preload("res://bg_2/Horseshoebg_4.png"),
]

@onready var navigations = [
	$Background/Navigation_1,
	$Background/Navigation_2,
	$Background/Navigation_3,
	$Background/Navigation_4,
]

var current_background = 0
var dialogue_open = false
var background_visits = [0, 0, 0, 0]
var talked_characters = []

func _ready() -> void:
	change_background(0)
	object_popup.item_taken.connect(_on_item_taken)


func change_background(index: int) -> void:
	if index < 0 or index >= backgrounds.size():
		return

	current_background = index
	background.texture = backgrounds[index]

	background_visits[index] += 1

	for i in range(navigations.size()):
		navigations[i].visible = (i == index)

	$Background/Characters_1.visible = (index == 0 and background_visits[0] >= 2)
	$Background/Characters_2.visible = (index == 1 and background_visits[1] >= 2)
	$Background/Characters_3.visible = (index == 2)
	$Background/Characters_4.visible = (index == 3)

	match index:
		0:
			if QuestTracker.is_item_found("john_fishing_pole") and not QuestTracker.quests["john_fishing_pole"]["completed"]:
				character_background_entered.emit("John")
			elif background_visits[index] >= 3 and not talked_characters.has("John"):
				talked_characters.append("John")
				character_background_entered.emit("John")
		1:
			if QuestTracker.is_item_found("lenny_list") and not QuestTracker.quests["lenny_list"]["completed"]:
				character_background_entered.emit("Lenny")
			elif background_visits[index] >= 3 and not talked_characters.has("Lenny"):
				talked_characters.append("Lenny")
				character_background_entered.emit("Lenny")
		2:
			if QuestTracker.quests["sadie_request"]["started"] and not QuestTracker.quests["sadie_request"]["completed"]:
				character_background_entered.emit("Sadie")
			elif not talked_characters.has("Sadie"):
				talked_characters.append("Sadie")
				character_background_entered.emit("Sadie")
		3:
			if QuestTracker.is_item_found("marybeth_pen") and not QuestTracker.quests["marybeth_pen"]["completed"]:
				character_background_entered.emit("MaryBeth")
			elif not talked_characters.has("MaryBeth"):
				talked_characters.append("MaryBeth")
				character_background_entered.emit("MaryBeth")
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


func _on_pen_button_pressed() -> void:
	if not QuestTracker.quests["marybeth_pen"]["started"]:
		return

	QuestTracker.find_item("marybeth_pen")
	$Background/Navigation_2/PenButton.hide()


func _on_fishing_pole_button_pressed() -> void:
	QuestTracker.start_quest("john_fishing_pole")
	QuestTracker.find_item("john_fishing_pole")
	$Background/Navigation_3/FishingPoleButton.hide()

func _on_item_taken(item_id: String) -> void:
	print("Item taken: ", item_id)

	if item_id == "lenny_list":
		QuestTracker.start_quest("lenny_list")
		QuestTracker.find_item("lenny_list")
		$Background/Navigation_2/LetterButton.hide()

func _on_letter_button_pressed() -> void:
	object_popup.current_item_id = "lenny_list"
	object_popup.visible = true
