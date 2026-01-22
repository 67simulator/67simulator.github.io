extends Node2D


var player_score := 0
var enemy_score := 0

@onready var player_label: Label = $PlayerScore
@onready var enemy_label: Label = $EnemyScore

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func score_point(who: String):
	if who == "Player":
		player_score += 1
	elif who == "Enemy":
		enemy_score += 1

	print("Score -> Player: %d | Enemy: %d" % [player_score, enemy_score])
	
	update_score_labels()

func update_score_labels():
	player_label.text = str(player_score)
	enemy_label.text = str(enemy_score)
