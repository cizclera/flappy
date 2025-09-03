extends CharacterBody2D

const JUMP_VELOCITY = -200.0

var flying : bool = false
var falling : bool = false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and flying == true:
		velocity += get_gravity() * delta
	
	
	# Handle jump.
	if flying == true and not is_on_floor():
		if Input.is_action_just_pressed("up") or Input.is_action_pressed("up"):
			velocity.y = JUMP_VELOCITY
	elif flying == false:
		velocity.y += 10


	move_and_slide()
