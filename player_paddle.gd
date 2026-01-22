extends CharacterBody2D

@export var speed := 400

func _physics_process(_delta):
	var direction := 0

	if Input.is_action_pressed("player_up"):
		direction -= 1
	if Input.is_action_pressed("player_down"):
		direction += 1

	velocity.y = direction * speed
	move_and_slide()
