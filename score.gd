extends Node2D

var player_score := 0
var enemy_score := 0

@onready var score_player: Label = $PlayerScore
@onready var score_enemy: Label = $EnemyScore

func add_score_player():
	player_score += 1
	score_player.text = str(player_score)

func add_score_enemy():
	enemy_score += 1
	score_enemy.text = str(enemy_score)
