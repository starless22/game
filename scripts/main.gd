extends Control



func _on_button_button_down() -> void:
	Globals.transit_to_scene("res://scenes/select_main.tscn")


func _on_exit_button_button_down() -> void:
	get_tree().quit()
