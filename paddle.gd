extends Node2D  # or CharacterBody2D if you need physics

@export var speed := 700
@export var difficulty_level := 1  # 0=EASY, 1=MEDIUM, 2=HARD, 3=EXPERT

@export var up_key := ""   # Manual input keys
@export var down_key := ""

@onready var collisionShape: CollisionShape2D = $CollisionShape2D
@onready var ball := get_parent().get_node("Ball")

# Internal AI state
var ai_control := true
var manual_control := false
var target_y := 0.0
var reaction_timer := 0.0
var reaction_time := 0.25
var error_range := 20.0

func _ready():
	# Set AI parameters based on difficulty
	match difficulty_level:
		0: reaction_time = 0.4; error_range = 40
		1: reaction_time = 0.25; error_range = 20
		2: reaction_time = 0.1; error_range = 5
		3: reaction_time = 0.05; error_range = 2

func _physics_process(delta):
	# Detect manual input
	if up_key != "" and down_key != "" and (Input.is_action_pressed(up_key) or Input.is_action_pressed(down_key)):
		manual_control = true
		ai_control = false
	else:
		if not manual_control:  # Only run AI if manual never activated
			ai_control = true

	# Update AI target
	if ai_control and ball:
		reaction_timer -= delta
		if reaction_timer <= 0:
			reaction_timer = reaction_time
			target_y = ball.position.y + randf_range(-error_range, error_range)

	# Move paddle
	if ai_control:
		_move_ai(delta)
	else:
		_move_manual(delta)

	# Clamp paddle to screen
	var half_height = collisionShape.shape.extents.y
	var screen_height = get_viewport_rect().size.y
	position.y = clamp(position.y, 0, screen_height - half_height * 2)

# -------- AI movement --------
func _move_ai(delta):
	var direction = target_y - position.y
	if abs(direction) > speed * delta:
		direction = sign(direction) * speed * delta
	position.y += direction

# -------- Manual movement --------
func _move_manual(delta):
	var dir = 0
	if Input.is_action_pressed(up_key):
		dir -= 1
	if Input.is_action_pressed(down_key):
		dir += 1
	position.y += dir * speed * delta
