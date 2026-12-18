extends Control

signal item_taken(item_id: String)

var current_item_id = ""

func _ready() -> void:
	visible = false
	$TakeButton.pressed.connect(_on_take_pressed)
	$LeaveButton.pressed.connect(_on_leave_pressed)

func show_item(item_id: String, title: String, description: String, texture: Texture2D) -> void:
	current_item_id = item_id
	$Contents.text = description
	visible = true

func _on_take_pressed() -> void:
	item_taken.emit(current_item_id)
	visible = false

func _on_leave_pressed() -> void:
	visible = false
