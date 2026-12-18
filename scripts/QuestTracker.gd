
extends Node

var quests = {
	"marybeth_pen": {
		"started": false,
		"item_found": false,
		"completed": false
	},
	"sadie_request": {
		"started": false,
		"item_found": false,
		"completed": false
	},
	"john_fishing_pole": {
		"started": false,
		"item_found": false,
		"completed": false
	},
	"lenny_list": {
		"started": false,
		"item_found": false,
		"completed": false
	},
	"sean_story": {
		"started": false,
		"completed": false
	}
}


func start_quest(quest_id: String) -> void:
	quests[quest_id]["started"] = true


func find_item(quest_id: String) -> void:
	quests[quest_id]["item_found"] = true


func complete_quest(quest_id: String) -> void:
	quests[quest_id]["completed"] = true


func is_item_found(quest_id: String) -> bool:
	return quests[quest_id]["item_found"]


func reset_from_chapter(chapter_id: int) -> void:
	if chapter_id <= 2:
		for quest_id in [
			"marybeth_pen",
			"sadie_request",
			"john_fishing_pole",
			"lenny_list"
		]:
			quests[quest_id] = {
				"started": false,
				"item_found": false,
				"completed": false
			}

	if chapter_id <= 3:
		quests["sean_story"] = {
			"started": false,
			"completed": false
		}
