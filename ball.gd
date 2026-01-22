extends CharacterBody2D

@export var speed := 300
var showing_six := true

@onready var label: Label = $NumberLabel

func _ready():
	print("ball _ready called")
	position = get_viewport_rect().size / 2
	var direction = Vector2(-1, randf_range(-0.8, 0.8)).normalized()
	velocity = direction * speed
	update_label()

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())

		# Toggle number ONLY when hitting a paddle
		if collision.get_collider().name.begins_with("Paddle"):
			showing_six = !showing_six
			update_label()
		
func update_label():
	if showing_six:
		label.text = "6"
	else:
		label.text = "7"
