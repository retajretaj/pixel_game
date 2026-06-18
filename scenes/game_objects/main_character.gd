extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -800.0

@onready var sprite_2d = $Sprite2D
@onready var walk_sound: AudioStreamPlayer = $walk_sound


var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func jump():
	velocity.y = JUMP_VELOCITY


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += gravity * delta
		sprite_2d.play("jumping")
		if walk_sound.playing:
			walk_sound.stop()
	else:
		var is_moving = abs(velocity.x) > 1
		if is_moving:
			sprite_2d.play("running")
			if not walk_sound.playing:
				walk_sound.play()
		else:
			sprite_2d.play("default")
			if walk_sound.playing:
				walk_sound.stop()

	# تنفيذ القفز عند الضغط
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump()

	# الحركة يمين/يسار
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 20)

	# الوجه
	sprite_2d.flip_h = velocity.x < 0

	move_and_slide()
