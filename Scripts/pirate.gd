extends Node2D

var there = false
var direction = -1
@export var speed := 100
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var spawn: Area2D = %Area2D
@onready var area_collision: CollisionShape2D = %CollisionShape2D
@onready var area_timer: Timer = $AreaTimer
@onready var spawn_timer: Timer = $SpawnTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_collision.disabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if there == false:
		collision.disabled = true
		sprite.play("blank")
		ray_cast_left.enabled = false
		ray_cast_left.enabled = false
	else:
		collision.disabled = false
		ray_cast_left.enabled = true
		ray_cast_left.enabled = true
		position.x += direction * speed * delta
		if ray_cast_right.is_colliding():
			direction = -1
			sprite.flip_h = true
		if ray_cast_left.is_colliding():
			direction = 1
			sprite.flip_h = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	area_collision.disabled = true
	area_timer.start()
	spawn_timer.start()

func _on_area_timer_timeout() -> void:
	area_collision.disabled = false


func _on_spawn_timer_timeout() -> void:
	there = true
	sprite.play("spawn")
	await sprite.animation_finished
	sprite.play("normal")
