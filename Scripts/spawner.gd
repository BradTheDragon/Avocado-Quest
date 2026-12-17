extends Area2D

@onready var spawn: Area2D = %Area2D
@onready var area_collision: CollisionShape2D = %CollisionShape2D
@onready var timer_area: Timer = $Timer_Area
@onready var timer_spawn: Timer = $Timer_Spawn
@onready var pirate = preload("res://Prefab Scenes/pirate.tscn")
@onready var game_manager: Node = $/root/test/game_manager


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_collision.disabled = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_body_entered(body: Node2D) -> void:
	area_collision.disabled = true
	timer_area.start()
	timer_spawn.start()

func _on_timer_area_timeout() -> void:
	area_collision.disabled = false


func _on_timer_spawn_timeout() -> void:
	var bob = pirate.instantiate()
	self.add_child(bob)
	bob.there = true
	bob.sprite.play("spawn")
	await bob.sprite.animation_finished
	bob.sprite.play("normal")
	game_manager.score_mult += 1
	
