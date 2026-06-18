extends Node

@onready var points_label: Label = $"../UI/Panel/PointsLabel"
@export var hearts: Array[Node]

@onready var coin_collect: AudioStreamPlayer = $"../coin_collect"

var points: int = 0
var lives: int = 3

func decrease_health():
	lives -= 1
	print("Lives:", lives)
	for i in range(hearts.size()):
		if i < lives:
			hearts[i].show()
		else:
			hearts[i].hide()
	if lives <= 0:
		call_deferred("reload_scene")

func reload_scene():
	get_tree().reload_current_scene()

func add_point():
	points += 1
	Global.coins = points  # ← حفظ النقاط هنا
	print("Points:", points)
	points_label.text = "coins: " + str(points)
	coin_collect.play()  # تشغيل صوت جمع العملة
