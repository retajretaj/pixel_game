extends Node

var time: float = 120.0  
var has_restarted := false
var alert_played := false
var reached_finish := false  # نستخدمه لإيقاف المؤقت عند الوصول للنهاية

@onready var label = $Panel/HBoxContainer/Label1
@onready var label2 = $Panel/HBoxContainer/Label2
@onready var label3 = $Panel/HBoxContainer/Label3
@onready var time_alert_sound: AudioStreamPlayer = $"../../TimeAlertSound"

func _process(delta: float) -> void:
	if has_restarted or reached_finish:
		return  # لا تنقص الوقت إذا خلص أو وصلت النهاية

	time -= delta

	var minutes = int(time / 60)
	var seconds = int(time) % 60
	var msec = int(fmod(time, 1) * 1000)

	# تحديث النصوص
	label.text = "%02d:" % minutes
	label2.text = "%02d." % seconds
	label3.text = "%03d" % msec

	# صوت التحذير عند 3 ثواني أو أقل (يشغل مرة واحدة فقط)
	if time <= 4.0 and not alert_played:
		time_alert_sound.play()
		alert_played = true

	if time <= 0.0:
		time = 0.0
		has_restarted = true
		restart_scene()

func restart_scene():
	get_tree().reload_current_scene()

# استدعِ هاي الدالة من كود النهاية لما اللاعب يوصل
func stop_timer():
	reached_finish = true
