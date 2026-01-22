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
	position += velocity * delta
	print("delta ", delta)
	print("velocity ", velocity)
	print("position ", position)

	# check collisions
	var collision = move_and_collide(Vector2.ZERO) # collision detection only
	if collision:
		if collision.collider.name.begins_with("Paddle"):
			showing_six = !showing_six
			update_label()
		velocity = velocity.bounce(collision.get_normal())
		
func update_label():
	if showing_six:
		label.text = "6"
	else:
		label.text = "7"
