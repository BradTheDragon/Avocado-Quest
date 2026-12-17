extends Node


@onready var pirate = preload("res://Prefab Scenes/pirate.tscn")
@onready var game_manager: Node = $/root/test/game_manager


func _ready() -> void:
	pass


func _on_timer_spawn_timeout() -> void:
	var tim = pirate.instantiate()
	self.add_child(tim)
	tim.there = true
	tim.sprite.play("spawn")
	await tim.sprite.animation_finished
	tim.sprite.play("normal")
	game_manager.score_mult += 0.5
