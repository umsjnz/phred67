extends CharacterBody2D
 
"../player1"
 
var SPEED = 150.0
var JUMP_VELOCITY = -300.0
var is_freeze = false
 
	
var count = 0
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
 
	# Handle jump.
	if Input.is_action_just_pressed("jump2") and count < 1:
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			count += 1
		elif is_on_floor() == false:
			velocity.y = JUMP_VELOCITY
			count += 1
	if is_on_floor() == true:
		count = 0
 
 
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left2", "right2")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

 
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Player1" and is_inside_tree():
			get_tree().reload_current_scene()	

 
	if Input.is_action_just_pressed("special") and use_effect == true :
		$tooltimer.start()
		JUMP_VELOCITY += 70
		SPEED += 150.0
		$"../Player1".JUMP_VELOCITY = $"../Player1".JUMP_VELOCITY + 50
		$"../Player1".SPEED = $"../Player1".SPEED - 25
		use_effect = false
var use_effect = true

 
 
func _on_tooltimer_timeout() -> void:
	JUMP_VELOCITY = JUMP_VELOCITY - 70
	SPEED = SPEED - 150
	$"../Player1".JUMP_VELOCITY = $"../Player1".JUMP_VELOCITY - 50
	$"../Player1".SPEED = $"../Player1".SPEED + 25
	$cooldowntimer.start()
	use_effect = false
 
 
func _on_cooldowntimer_timeout() -> void:
	use_effect = true
 
	

 
 
