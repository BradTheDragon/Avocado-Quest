extends CharacterBody2D

var is_dead = false
var there = false
var direction = -1
@export var speed = 180
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var player: CharacterBody2D = $/root/test/MrAvocado
@onready var game_manager: Node = $root/test/game_manager
@onready var ray_cast_down_1: RayCast2D = $RayCastDown1
@onready var ray_cast_down_2: RayCast2D = $RayCastDown2


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if is_dead:
		return
	if there == false:
		collision.disabled = true
		sprite.hide()
		ray_cast_left.enabled = false
		ray_cast_right.enabled = false
	else:
		collision.disabled = false
		ray_cast_left.enabled = true
		ray_cast_right.enabled = true
		sprite.show()
		position.x += direction * speed * delta
		if ray_cast_right.is_colliding():
			if ray_cast_right.get_collider().get_collision_layer_value(3):
				direction = -1
				sprite.flip_h = false
			if ray_cast_right.get_collider().get_collision_layer_value(2):
				player._reload_scene()
		if ray_cast_left.is_colliding():
			if ray_cast_left.get_collider().get_collision_layer_value(3):
				direction = 1
				sprite.flip_h = true
			if ray_cast_left.get_collider().get_collision_layer_value(2):
				player._reload_scene()
		if ray_cast_down_1.is_colliding() or ray_cast_down_2.is_colliding():
			is_dead = true
			collision.disabled = true
			ray_cast_left.enabled = false
			ray_cast_right.enabled = false
			ray_cast_down_1.enabled = false
			ray_cast_down_2.enabled = false
			if game_manager:
				game_manager.score += 1
			sprite.play("die")
			await sprite.animation_finished
			queue_free()
