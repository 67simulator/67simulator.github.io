extends CharacterBody2D

@export var speed := 400

func _physics_process(delta):
	var direction := 0

	if Input.is_action_pressed("ui_left"):
		direction -= 1
	if Input.is_action_pressed("ui_right"):
		direction += 1

	velocity.y = direction * speed
	move_and_slide()
