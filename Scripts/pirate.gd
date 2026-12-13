extends Node2D

var there = false
var direction = -1
@export var speed := 100
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var area_timer: Timer = $AreaTimer
@onready var spawn_timer: Timer = $SpawnTimer
@onready var player = $/root/test/MrAvocado


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
