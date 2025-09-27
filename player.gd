extends CharacterBody2D
 
 
var SPEED = 200.0
var JUMP_VELOCITY = -500.0
func _ready() -> void:
	add_to_group("Player1")
var count = 0
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


 
	# Handle jump.
	if Input.is_action_just_pressed("jump1") and count < 1:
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
	var direction := Input.get_axis("left1", "right1")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
 
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Player 2" and is_inside_tree():
			get_tree().reload_current_scene()


func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Player1"):
		$"../CanvasLayer".visible = true
		get_tree().paused = true
