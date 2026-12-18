
extends Node

var consequences_by_chapter = {
	1: [],
	2: [],
	3: []
}

var relationships_by_chapter = {
	1: {
		"John": 0, "Charles": 0, "Dutch": 0,
		"Lenny": 0, "MaryBeth": 0, "Sadie": 0,
		"Sean": 0, "Tilly": 0
	},
	2: {
		"John": 0, "Charles": 0, "Dutch": 0,
		"Lenny": 0, "MaryBeth": 0, "Sadie": 0,
		"Sean": 0, "Tilly": 0
	},
	3: {
		"John": 0, "Charles": 0, "Dutch": 0,
		"Lenny": 0, "MaryBeth": 0, "Sadie": 0,
		"Sean": 0, "Tilly": 0
	}
}

var journal_entries_by_chapter = {
	1: [],
	2: [],
	3: []
}

var completed_talks_by_chapter = {
	1: [],
	2: [],
	3: []
}


func record_consequence(consequence: String) -> bool:
	var consequences = consequences_by_chapter[Globals.selected_level_id]

	if consequences.has(consequence):
		return false

	consequences.append(consequence)
	print("Recorded consequence: ", consequence)
	return true


func print_all_consequences() -> void:
	print(consequences_by_chapter[Globals.selected_level_id])


func has_consequence(consequence: String) -> bool:
	return consequences_by_chapter[Globals.selected_level_id].has(consequence)


func add_journal_entry(entry: String) -> void:
	var entries = journal_entries_by_chapter[Globals.selected_level_id]

	if entries.has(entry):
		return

	entries.append(entry)
	print("Journal updated: ", entry)


func print_journal() -> void:
	print(journal_entries_by_chapter[Globals.selected_level_id])


func update_relationship(character_name: String, consequence: String) -> void:
	var relationships = relationships_by_chapter[Globals.selected_level_id]

	if consequence.ends_with("_distrust"):
		relationships[character_name] -= 1
	elif consequence.ends_with("_trust"):
		relationships[character_name] += 1

	print("Relationship scores: ", relationships)


func print_relationships() -> void:
	print(relationships_by_chapter[Globals.selected_level_id])


func is_talk_completed(character_name: String) -> bool:
	return completed_talks_by_chapter[Globals.selected_level_id].has(character_name)


func complete_talk(character_name: String) -> void:
	var talks = completed_talks_by_chapter[Globals.selected_level_id]

	if talks.has(character_name):
		return

	talks.append(character_name)
	print("Completed talks: ", talks)


func all_talks_completed() -> bool:
	var chapter_id = Globals.selected_level_id
	var required_characters = Globals.chapter_characters[chapter_id - 1]

	for character in required_characters:
		if not is_talk_completed(character):
			return false

	return true


func reset_checklist() -> void:
	completed_talks_by_chapter[Globals.selected_level_id].clear()
	
func reset_from_chapter(chapter_id: int) -> void:
	for i in range(chapter_id, 4):
		consequences_by_chapter[i].clear()
		journal_entries_by_chapter[i].clear()
		completed_talks_by_chapter[i].clear()

		for character in relationships_by_chapter[i]:
			relationships_by_chapter[i][character] = 0
			
func get_relationship_level(character_name: String) -> String:
	var score = relationships_by_chapter[Globals.selected_level_id][character_name]

	if score > 0:
		return "positive"
	elif score < 0:
		return "negative"
	else:
		return "neutral"
