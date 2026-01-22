extends CharacterBody2D

@export var speed := 400

@onready var collisionShape: CollisionShape2D = $PaddleStaticBody2D/PaddleCollisionShape2D

func _physics_process(delta):
	var input_dir := 0
	if Input.is_action_pressed("player_up"):
		input_dir -= 1
	if Input.is_action_pressed("player_down"):
		input_dir += 1

	position.y += input_dir * speed * delta

	# Get screen height
	var screen_height = get_viewport_rect().size.y
	var half_height = collisionShape.shape.extents.y

	# Clamp the paddle so it stays fully on-screen
	position.y = clamp(position.y, 0, screen_height - half_height - half_height)
