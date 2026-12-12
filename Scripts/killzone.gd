extends Area2D

signal die

@onready var player := $"root/test/MrAvocado/"

func _on_body_entered(body: Node2D) -> void:
	emit_signal("die")
