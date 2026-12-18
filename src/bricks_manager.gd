extends Node2D

func _ready() -> void:
	pass
func _process(delta: float) -> void:
	pass
	
func _on_brick_hit(object: StaticBody2D) -> void:
	object.queue_free()
