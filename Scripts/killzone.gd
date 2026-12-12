extends Area2D

signal die

@onready var player = get_tree().root.get_node("test/MrAvocado")

func _ready() -> void:
	die.connect(player._reload_scene)

func _ready() -> void:
	

func _on_body_entered(body: Node2D) -> void:
	if body == player:
		emit_signal("die")
	
