extends Node

@onready var score_label: Label = $ScoreLabel
var score = 0
var score_mult = 1
var score_final = 0


func _process(delta: float) -> void:
	score_final = score * score_mult
	score_label.text= "Score: " + str(score_final)
