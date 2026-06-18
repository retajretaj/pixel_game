extends Node

@onready var pause_panel: Panel = %PausePanel
@onready var timer_node: Node = $"../timer"
@onready var button_click: AudioStreamPlayer = $button_click

func _ready() -> void:
	pause_panel.hide()  # نخفي البانل عند البداية
	if timer_node:
		timer_node.set_process(false)  # نوقف العداد لما اللعبة تبدا

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = true
		pause_panel.show()
		if timer_node:
			timer_node.set_process(false)  # توقف العداد لما توقف اللعبة

func _on_resume_pressed() -> void:
	button_click.play()
	get_tree().paused = false
	pause_panel.hide()
	if timer_node:
		timer_node.set_process(true)  # شغل العداد لما تضغط Resume

func _on_menu_pressed() -> void:
	button_click.play()
	get_tree().paused = false
	await get_tree().create_timer(0.2).timeout  # ننتظر شوي ليشتغل الصوت
	get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")
