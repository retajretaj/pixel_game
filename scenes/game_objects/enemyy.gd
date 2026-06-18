extends RigidBody2D

@onready var game_manager: Node = %GameManager
@onready var hit_sound: AudioStreamPlayer = $"../../../HitSoundPlayer"

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		var y_dalta = position.y - body.position.y
		if y_dalta > 30:
			print("Decrease enemy")
			queue_free()
			body.jumpe()
		else:
			print("Decrease player health")
			game_manager.decrease_health()
			hit_sound.play()  
			
