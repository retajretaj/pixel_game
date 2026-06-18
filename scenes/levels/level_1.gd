extends Node

@onready var audio_start = $AudioStart

func _ready() -> void:
	audio_start.play()

@onready var hit_player = $HitSoundPlayer

func plater_hit():
	hit_player.play()
