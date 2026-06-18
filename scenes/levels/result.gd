extends Node

@onready var result := $"../../UI/result"  # CanvasLayer
@onready var points_label = $"../../UI/result/HBoxContainer/Label2"
@onready var rank_label = $"../../UI/result/HBoxContainer/Label3"
@onready var finish = $"../../SceneObjects/Finish"

@onready var rank_bad_sound: AudioStreamPlayer = $"../../rank_bad_sound"
@onready var rank_good_sound: AudioStreamPlayer = $"../../rank_good_sound"
@onready var rank_so_good_sound: AudioStreamPlayer = $"../../rank_so_good_sound"
@onready var button_click: AudioStreamPlayer = $button_click  # عدل المسار حسب مكان الصوت عندك

@onready var music_toggle_button: Button = $"../../UI/music_toggle_button"
@onready var background_music: AudioStreamPlayer = $"../../BackgroundMusic"

func _ready() -> void:
	result.visible = false  # اخفاء شاشة النتيجة عند بداية المشهد
	finish.body_entered.connect(_on_finish_area_body_entered)
	music_toggle_button.pressed.connect(_on_music_toggle_button_pressed)
	update_button_text()

func _on_finish_area_body_entered(body: Node) -> void:
	if body.name == "CharacterBody2D":
		show_results()

func show_results() -> void:
	result.visible = true
	var points = Global.coins
	print("Current points:", points)
	points_label.text = "THE RESULT\n%d" % points

	var rank_text = get_rank(points)
	rank_label.text = rank_text

	match rank_text:
		"SO GOOD\n★★★":
			rank_so_good_sound.play()
		"GOOD\n★★✩":
			rank_good_sound.play()
		"SO BAD\n✩✩✩":
			rank_bad_sound.play()

func get_rank(points: int) -> String:
	if points >= 25:
		return "SO GOOD\n★★★"
	elif points >= 15:
		return "GOOD\n★★✩"
	else:
		return "SO BAD\n✩✩✩"

func _on_to_level_2_pressed() -> void:
	button_click.play()
	await button_click.finished
	if get_tree():
		get_tree().change_scene_to_file("res://scenes/levels/level2.tscn")

func _on_to_menu_pressed() -> void:
	button_click.play()
	await button_click.finished
	if get_tree():
		get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")

func _on_music_toggle_button_pressed() -> void:
	if background_music.playing:
		background_music.stop()
	else:
		background_music.play()

	update_button_text()
	music_toggle_button.release_focus()  # 🔥 هذا هو السطر اللي بيحل المشكلة

func update_button_text() -> void:
	if background_music.playing:
		music_toggle_button.text = "🔊" 
	else:
		music_toggle_button.text = "🔇"
