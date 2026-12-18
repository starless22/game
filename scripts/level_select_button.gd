extends Button

var my_level = 0

@onready var name_label = $NameLabel
@onready var camp_image = $CampImage
@onready var chapter_label = $ChapterLabel
@onready var percent_label = $percent
@onready var replay_button = $ReplayButton



func _on_mouse_entered() -> void:
	camp_image.modulate = Color(1.2, 1.2, 1.2)


func _on_mouse_exited() -> void:
	camp_image.modulate = Color.WHITE

var level_names = [
	"Colter",
	"Horsehoe Overlook",
	"Clemens Point"
]

var level_images = [
	preload("res://colter.jpg"),
	preload("res://horseshoe.jpg"),
	preload("res://clemens.jpg")
]

func init_view(lvl):
	my_level = lvl
	name_label.text = level_names[lvl-1]
	camp_image.texture = level_images[lvl-1]
	chapter_label.text = str(lvl)
	percent_label.text = str(Globals.level_completion[lvl-1]) + " % complete"
	replay_button.disabled = Globals.level_completion[lvl - 1] == 0

	if replay_button.disabled:
		replay_button.modulate = Color.GRAY
	else:
		replay_button.modulate = Color.WHITE
	

func _on_button_down() -> void:
	Globals.selected_level_id = my_level
	Globals.transit_to_scene("res://scenes/game_screen.tscn")


func _on_button_button_down() -> void: # replay
	Globals.selected_level_id = my_level

	Globals.reset_progress_from_chapter(my_level)
	DialogueTracker.reset_from_chapter(my_level)
	QuestTracker.reset_from_chapter(my_level)

	Globals.transit_to_scene("res://scenes/game_screen.tscn")
