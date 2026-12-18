extends Control

func _ready() -> void:
	get_tree().paused = true


func _on_exit_button_button_down() -> void:
	get_tree().paused = false
	Globals.transit_to_scene("res://scenes/select_main.tscn")


func _on_continue_button_button_down() -> void:
	get_tree().paused = false
	self.queue_free()
