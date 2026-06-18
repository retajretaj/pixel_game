extends Node

@onready var button_click: AudioStreamPlayer = $button_click

func _on_level_1_pressed() -> void:
	button_click.play()
	await button_click.finished
	get_tree().change_scene_to_file("res://scenes/levels/level1.tscn")

func _on_level_2_pressed() -> void:
	button_click.play()
	await button_click.finished
	get_tree().change_scene_to_file("res://scenes/levels/level2.tscn")
