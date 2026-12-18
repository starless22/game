extends Node

var selected_level_id = 1

var all_levels = [
	"res://scenes/level_1.tscn",
	"res://scenes/level_2.tscn",
	"res://scenes/level_3.tscn"
]

var chapter_characters = [
	["John", "Charles", "Dutch"],
	["John", "Lenny", "MaryBeth", "Sadie"],
	["Dutch", "Sadie", "Sean", "Tilly"]
]

var level_completion = [0,0,0]
var chapter_character_counts = [3, 4, 4]
var sessions_completed = [0, 0, 0]

func update_chapter_progress(chapter_id: int, talks_completed: int):
	var index = chapter_id - 1
	var total = chapter_character_counts[index]

	level_completion[index] = roundi(
		float(talks_completed) / total * 100
	)
	
func transit_to_scene(scn):
	var tm = preload("res://scenes/transition_manager.tscn").instantiate()
	tm.transit_to_scene(scn)
	get_tree().root.add_child(tm)

func reset_progress_from_chapter(chapter_id: int) -> void:
	for i in range(chapter_id - 1, level_completion.size()):
		level_completion[i] = 0
		sessions_completed[i] = 0
