extends CharacterBody2D

@export var speed := 600

@onready var showing_six := true
@onready var label: Label = $NumberLabel
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@onready var ball_radius = collision_shape_2d.shape.radius * 2

func _ready():
	reset_ball()

func reset_ball():
	print(ball_radius)
	position = get_viewport_rect().size / 2
	var xDir = randi_range(0, 1)      # Returns either 0 or 1
	showing_six = false
	if xDir == 0:
		xDir = -1
		showing_six = true
	var direction = Vector2(xDir, randf_range(-0.8, 0.8)).normalized()
	velocity = direction * speed
	update_label()

func _physics_process(delta):
	# Move the ball and check for collisions
	var collision = move_and_collide(velocity * delta)
	if collision:
		# Bounce off whatever we hit
		velocity = velocity.bounce(collision.get_normal())

		# Toggle number ONLY when hitting a paddle
		if collision.get_collider().name.begins_with("Paddle"):
			showing_six = !showing_six
			update_label()

	# Check for top/bottom wall bounce
	var screen_size = get_viewport_rect().size
	if position.y <= 0:   # top wall
		position.y = 0
		velocity.y = abs(velocity.y)   # bounce down
	elif position.y + ball_radius >= screen_size.y:  # bottom wall
		position.y = screen_size.y - ball_radius
		velocity.y = -abs(velocity.y)  # bounce up

	# Check for left/right out-of-bounds (scoring)
	if position.x < 0:  # Ball passed left side
		get_parent().score_point("Enemy")   # call a function in Main to add score
		reset_ball()
	elif position.x > screen_size.x:  # Ball passed right side
		get_parent().score_point("Player")
		reset_ball()

func update_label():
	if showing_six:
		label.text = "6"
	else:
		label.text = "7"
