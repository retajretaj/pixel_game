extends Area2D

@export var target_level : PackedScene

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		var timer_node = get_node_or_null("../../UI/timer")
		if timer_node:
			timer_node.stop_timer()  
		call_deferred("_change_scene")

func _change_scene() -> void:
	get_tree().change_scene_to_packed(target_level)
