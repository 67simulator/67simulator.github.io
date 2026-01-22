extends "res://paddle.gd"

func _ready():
	up_key = "player_up"
	down_key = "player_down"
	speed = 800   # Faster for human
	difficulty_level = randi_range(0,3)  # Optional, AI won't matter here if manual
	print("player:", difficulty_level)
	collisionShape = $PaddleStaticBody2D/PaddleCollisionShape2D
