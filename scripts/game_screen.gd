extends Control

const CHAPTER_DIALOGUES = [
	preload("res://dialogues/colter_dialogues.gd"),
	preload("res://dialogues/horseshoe_dialogues.gd"),
	preload("res://dialogues/clemens_dialogues.gd")
]

const CHAPTER_REFLECTIONS = [
	preload("res://dialogues/colter_reflections.gd"),
	preload("res://dialogues/horseshoe_reflections.gd"),
	preload("res://dialogues/clemens_reflections.gd")
]

signal return_to_background_requested(index: int)
signal navigation_visibility_requested(is_visible: bool)
signal sean_quest_started
signal sean_quest_finished

var exit_background_index = 0

var current_dialogues
var current_reflections
var current_chapter_characters

var menu = null
var game_time = 0
var dialogue_request_id = 0

var current_dialogue_owner = ""

var sean_quest_active = false
var sean_quest_time = 0

func _ready() -> void:
	var chapter_index = Globals.selected_level_id - 1

	current_dialogues = CHAPTER_DIALOGUES[chapter_index]
	current_reflections = CHAPTER_REFLECTIONS[chapter_index]
	current_chapter_characters = Globals.chapter_characters[chapter_index]

	$DialogueUI.visible = false

	var current_level_scene = load(
		Globals.all_levels[Globals.selected_level_id - 1]
	).instantiate()

	return_to_background_requested.connect(current_level_scene.change_background)
	navigation_visibility_requested.connect(current_level_scene.set_navigation_visibility)
	current_level_scene.character_background_entered.connect(_on_character_background_entered)

	add_child(current_level_scene)
	move_child(current_level_scene, 0)

	$DialogueUI.z_index = 10
	$CharacterSprite.z_index = 10
	$JournalButton.pressed.connect(_on_journal_button_pressed)
	
	sean_quest_started.connect(_on_sean_quest_started)
	sean_quest_finished.connect(_on_sean_quest_finished)
	
	play_intro()


func hide_dialogue() -> void:
	$DialogueUI.visible = false
	$CharacterSprite.visible = false
	navigation_visibility_requested.emit(true)


func show_dialogue(character_name: String, dialogue: String) -> void:
	$DialogueUI.visible = true
	$CharacterSprite.visible = true
	$DialogueUI/CharacterName.text = character_name
	$DialogueUI/DialogueText.text = dialogue
	navigation_visibility_requested.emit(false)

func _on_pause_button_button_down() -> void:
	if menu == null:
		menu = preload("res://scenes/menu.tscn").instantiate()
		menu.z_index = 20
		add_child(menu)

func show_choices(choices: Array, show_end_button: bool = true) -> void:
	var container = $DialogueUI/ChoicesContainer

	for child in container.get_children():
		child.queue_free()

	for choice in choices:
		var center = CenterContainer.new()
		container.add_child(center)

		var button = Button.new()
		button.text = choice["text"]
		button.custom_minimum_size = Vector2(450, 35)

		center.add_child(button)
		button.pressed.connect(_on_choice_selected.bind(choice))

	if show_end_button:
		var end_button = Button.new()
		end_button.text = "Not now"
		end_button.custom_minimum_size = Vector2(450, 35)
		end_button.pressed.connect(_on_end_conversation)

		var center = CenterContainer.new()
		container.add_child(center)
		center.add_child(end_button)


func _on_end_conversation() -> void:
	var character_name = current_dialogue_owner

	DialogueTracker.complete_talk(character_name)

	if character_name == "Sadie" and QuestTracker.quests["sadie_request"]["started"]:
		QuestTracker.complete_quest("marytbeth_request")

	if character_name == "John" and QuestTracker.is_item_found("john_fishing_pole"):
		QuestTracker.complete_quest("john_fishing_pole")

	var required = Globals.chapter_characters[Globals.selected_level_id - 1]
	var completed = 0

	for character in required:
		if DialogueTracker.is_talk_completed(character):
			completed += 1

	Globals.update_chapter_progress(Globals.selected_level_id, completed)

	if DialogueTracker.all_talks_completed():
		show_arthur_closing()
		return

	hide_dialogue()
	return_to_background_requested.emit(exit_background_index)
	
	update_diary()

func show_arthur_closing() -> void:
	current_dialogue_owner = "Arthur"

	var dialogue = current_dialogues.DIALOGUES["Arthur"]["closing"]

	show_dialogue("Arthur", dialogue["text"])
	$CharacterSprite.visible = false
	show_choices(dialogue["choices"], false)


func _on_timer_timeout() -> void:
	game_time += 1
	$TimerLable.text = "Game time: " + str(game_time)
	$TimerLable.visible = true

	if sean_quest_active:
		sean_quest_time += 1


func _on_character_background_entered(character_name: String) -> void:
	hide_dialogue()

	match character_name:
		"John":
			exit_background_index = 0
		"Charles":
			exit_background_index = 0
		"Dutch":
			exit_background_index = 0
		"MaryBeth":
			exit_background_index = 0
		"Sadie":
			exit_background_index = 1
		"Lenny":
			exit_background_index = 1
		#"Sean":
			#exit_background_index = 1

	var dialogue_key = "start"

	if character_name == "MaryBeth" and QuestTracker.is_item_found("marybeth_pen"):
		dialogue_key = "pen_return"

	if character_name == "Sadie" and QuestTracker.quests["sadie_request"]["started"] and not QuestTracker.quests["sadie_request"]["completed"]:
		dialogue_key = "marybeth_request"

	if character_name == "John" and QuestTracker.is_item_found("john_fishing_pole") and not QuestTracker.quests["john_fishing_pole"]["completed"]:
		dialogue_key = "fishing_pole_found"

	if character_name == "Lenny" and QuestTracker.is_item_found("lenny_list") and not QuestTracker.quests["lenny_list"]["completed"]:
		dialogue_key = "father_list_found"

	current_dialogue_owner = character_name

	var dialogue = current_dialogues.DIALOGUES[character_name][dialogue_key]

	display_dialogue_node(character_name, dialogue)


func _on_choice_selected(choice: Dictionary) -> void:
	var character_name = current_dialogue_owner
	
	if character_name == "Sean" and choice["next"] == "sean_ending":
		sean_quest_finished.emit()
	
	if character_name == "Sean" and choice["next"] == "sadie_question":
		sean_quest_started.emit()

	if character_name == "MaryBeth" and choice["next"] == "pen_quest":
		QuestTracker.start_quest("marybeth_pen")
		update_diary()

	if character_name == "MaryBeth" and choice["next"] == "hobby":
		QuestTracker.complete_quest("marybeth_pen")
		update_diary()

	if character_name == "MaryBeth" and choice["next"] == "sadie_quest":
		QuestTracker.start_quest("sadie_request")
		update_diary()

	if character_name == "Lenny" and QuestTracker.is_item_found("lenny_list"):
		QuestTracker.complete_quest("lenny_list")
		update_diary()

	# Handle chapter results for all three chapters.
	if character_name == "Arthur" and choice["next"] in ["colter_results", "horseshoe_results", "clemens_results"]:
		show_chapter_results()
		return

	var is_new = DialogueTracker.record_consequence(choice["consequence"])

	if is_new:
		DialogueTracker.update_relationship(character_name, choice["consequence"])

	var next_dialogue = current_dialogues.DIALOGUES[character_name][choice["next"]]

	display_dialogue_node(character_name, next_dialogue)


func update_character_sprite(character_name: String, expression: String) -> void:
	var chapter_folder = "sprites_" + str(Globals.selected_level_id)

	var sprite_folder = character_name
	var sprite_name = character_name

	if Globals.selected_level_id == 2 and character_name == "John":
		sprite_folder = "John2"
		sprite_name = "John2"

	if Globals.selected_level_id == 3 and character_name == "Sadie":
		sprite_folder = "Sadie2"
		sprite_name = "sadie2"

	if Globals.selected_level_id == 3 and character_name == "Dutch":
		sprite_folder = "Dutch2"
		sprite_name = "Dutch2"

	var image_path = "res://" + chapter_folder + "/" + sprite_folder + "/" + sprite_name + "_"

	match expression:
		"neutral":
			image_path += "normal.png"
		"happy":
			image_path += "happy.png"
		"upset", "shocked":
			image_path += "shocked.png"
		_:
			image_path += "normal.png"

	var sprite = $CharacterSprite
	var texture = load(image_path)

	if texture == null:
		push_error("Sprite not found: " + image_path)
		return

	sprite.texture = texture
	sprite.scale = Vector2.ONE
	sprite.size = texture.get_size()

	sprite.position = Vector2(138, 50)

	if character_name == "MaryBeth" or character_name == "Sadie" or character_name == "Lenny" or character_name == "John":
		sprite.position.y += 50
	
	if character_name == "Tilly":
		sprite.position.y += 70


func display_dialogue_node(character_name: String, dialogue: Dictionary) -> void:
	var speaker = character_name

	if dialogue.has("speaker"):
		speaker = dialogue["speaker"]

	show_dialogue(speaker, dialogue["text"])
	update_character_sprite(speaker, dialogue["expression"])
	show_choices(dialogue["choices"])

	if dialogue.has("journal"):
		DialogueTracker.add_journal_entry(dialogue["journal"])


func show_chapter_results() -> void:
	hide_dialogue()
	$CharacterSprite.visible = false
	$ResultsUI.visible = true

	var container = $ResultsUI/VBoxContainer/ReflectionsContainer

	for child in container.get_children():
		child.queue_free()

	for character_name in current_chapter_characters:
		var relationship = DialogueTracker.get_relationship_level(character_name)
		var reflection = current_reflections.REFLECTIONS[character_name][relationship]

		var label = Label.new()
		label.text = character_name + ": " + reflection
		label.add_theme_color_override("font_color", Color("#444444"))
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		container.add_child(label)


func _on_continue_button_button_down() -> void:
	get_tree().change_scene_to_file("res://scenes/select_main.tscn")
	
func _on_journal_button_pressed() -> void:
	$DiaryUI.visible = not $DiaryUI.visible

	if $DiaryUI.visible:
		update_diary()


func update_diary() -> void:
	var people_list = $DiaryUI/DiaryBackground/PeopleList
	var quests_list = $DiaryUI/DiaryBackground/QuestsList

	# Clear old entries
	for child in people_list.get_children():
		child.queue_free()

	for child in quests_list.get_children():
		child.queue_free()

	# People
	for character in current_chapter_characters:
		var label = RichTextLabel.new()
		var completed = DialogueTracker.is_talk_completed(character)

		label.bbcode_enabled = true
		label.fit_content = true
		label.scroll_active = false

		if completed:
			label.text = "[color=#777777][s]" + character + "[/s][/color]"
		else:
			label.text = "[color=#444444]" + character + "[/color]"

		people_list.add_child(label)

	# Quests
	var chapter_quests = []

	match Globals.selected_level_id:
		2:
			chapter_quests = [
				["marybeth_pen", "Find Mary-Beth's pen"],
				["sadie_request", "Help Sadie"],
				["john_fishing_pole", "Find John's fishing pole"],
				["lenny_list", "Find Lenny's list"]
			]
		3:
			chapter_quests = [
				["sean_story", "Sean's request"]
			]

	for quest in chapter_quests:
		var quest_id = quest[0]

		if QuestTracker.quests[quest_id]["started"]:
			var label = RichTextLabel.new()
			var completed = QuestTracker.quests[quest_id]["completed"]

			label.bbcode_enabled = true
			label.fit_content = true
			label.scroll_active = false

			if completed:
				label.text = "[color=#777777][s]" + quest[1] + "[/s][/color]"
			else:
				label.text = "[color=#444444]" + quest[1] + "[/color]"

			quests_list.add_child(label)

func _on_sean_quest_started() -> void:
	sean_quest_time = 0
	sean_quest_active = true
	$Timer.start()
	print("Sean's quest timer started!")


func _on_sean_quest_finished() -> void:
	$Timer.stop()
	$TimerLable.visible = false
	sean_quest_active = false

	if sean_quest_time > 20:
		DialogueTracker.update_relationship("Sean", "sean_distrust")
		print("Sean lost trust. Time: ", sean_quest_time)
	else:
		DialogueTracker.update_relationship("Sean", "sean_trust")
		print("Sean gained trust. Time: ", sean_quest_time)
		
func play_intro() -> void:
	var animations = {
		1: "Colter",
		2: "Horseshoe",
		3: "Clemens"
	}

	var animation_name = animations[Globals.selected_level_id]

	$IntroLayer.visible = true
	$IntroLayer/IntroAnimation.play(animation_name)

	await $IntroLayer/IntroAnimation.animation_finished

	$IntroLayer.visible = false
	
func _on_intro_animation_finished() -> void:
	$IntroLayer.visible = false
