extends Control


func _ready() -> void:
	for i in range(Globals.all_levels.size()):
		var b = preload("res://scenes/level_select_button.tscn").instantiate()
		add_child(b)
		b.init_view(i+1)
		b.position.x = 150 + 280 * i
		b.position.y = 180

func _on_button_button_down() -> void:
	Globals.transit_to_scene("res://scenes/main.tscn")
