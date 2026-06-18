extends Node

@onready var audio_start = $AudioStart

func _ready() -> void:
	audio_start.play()
