extends CharacterBody2D
var timer_ticks = true
var time_sec = 0
var time_min = 0
var double_jump = false
var speed_mult = 1
var SPEED = 100.0
const JUMP_VELOCITY = -200.0
var can_double_jump = false
var didnt_jump = false

@onready var sprite: Sprite2D = $Camera2D/Sprite2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var can_boost = true
var dead = false :
	set(value) :
		dead = value
		if value == true:
			trigger_death()

func trigger_death():
	SPEED = 0
	velocity = Vector2(0,0)
	$AnimatedSprite2D.self_modulate = Color(1, 0, 0, 1)
	await get_tree().create_timer(0.1).timeout
	$AnimatedSprite2D.self_modulate = Color(1, 0, 0, 0)
	await get_tree().create_timer(0.1).timeout
	position = Vector2(370, -100)
	SPEED = 100
	$AnimatedSprite2D.self_modulate = Color(1, 1, 1, 1)
func _ready():
	boost()
	Speed_clock()

func boost():
	while true:
		await get_tree().create_timer(0.01).timeout
		if Input.is_action_pressed("boost") and can_boost:
			spin_the_knob()
			can_boost = false
			speed_mult = 1.5
			await get_tree().create_timer(1.5).timeout
			$"Progressbar timer".start()
			while $"Progressbar timer".get_time_left() != 0:
				await get_tree().create_timer(0.01).timeout
				var Can_spin_cooldown = $"Progressbar timer".get_time_left()
				sprite.rotation = Can_spin_cooldown * 5
				if speed_mult > 1:
					speed_mult = 1.5 * Can_spin_cooldown * 1.2
				else:
					speed_mult = 1


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		$Timer.start()
		double_jump = false

	# Handle jump.
	if not $Timer.is_stopped() or double_jump == true:
		if Input.is_action_just_pressed("up"):
			$Timer.stop()
			if double_jump == false and can_double_jump == true:
				double_jump = true
			else:
				double_jump = false
			velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("default")
	else:
			animated_sprite.play("jump")
	if direction:
		velocity.x = direction * SPEED * speed_mult
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_progressbar_timer_timeout() -> void:
	can_boost = true

func activate_jump():
	can_double_jump = true


func _on_timer_timeout() -> void:
	double_jump = true
func spin_the_knob():
	for i in range(8):
		await get_tree().create_timer(0.01).timeout
		$Camera2D/Sprite2D.rotate(0.6)

func Speed_clock():
	while timer_ticks == true:
		await get_tree().create_timer(1).timeout
		time_sec += 1
		if time_sec == 60:
			time_sec = 0
			time_min += 1
		if time_sec <= 9 and time_min <= 9:
			$"Camera2D/Speedrun clock".text = "0" + str(time_min) + ":0" + str(time_sec)
		elif time_sec <= 9:
			$"Camera2D/Speedrun clock".text = str(time_min) + ":0" + str(time_sec)
		elif time_min <= 9:
			$"Camera2D/Speedrun clock".text = "0" + str(time_min) + ":" + str(time_sec)
		else:
			$"Camera2D/Speedrun clock".text = str(time_min) + ":" + str(time_sec)


func timer_ticks_stop():
	timer_ticks = false
