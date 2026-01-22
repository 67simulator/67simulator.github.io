extends "res://paddle.gd"

func _ready():
	up_key = "ui_up"
	down_key = "ui_down"
	speed = 800   # Faster for human
	difficulty_level = randi_range(0,3)  # Optional, AI won't matter here if manual
	print("enemy:", difficulty_level)
	collisionShape = $PaddleStaticBody2D/PaddleCollisionShape2D
