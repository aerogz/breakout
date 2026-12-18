extends Node

@export var BRICK: PackedScene = preload("res://src/Entities/Bricks/bricks.tscn")
var score: int= 0


func _ready() -> void:
	spawn_bricks()
	
func _process(delta: float) -> void:
	pass
	
func spawn_bricks() -> void:
	for i in range(1, 4 + 1): 
		for j in range(1, 7 + 1):
			var brick: StaticBody2D = BRICK.instantiate()
			brick.position = Vector2(0,0)
			match i: #figure the math out to just scale it
				1: brick.position = Vector2(brick.position.x, brick.position.y - 256.0) 
				2: brick.position = Vector2(brick.position.x, brick.position.y - 192.0)
				3: brick.position = Vector2(brick.position.x, brick.position.y - 128.0)
				4: brick.position = Vector2(brick.position.x, brick.position.y - 64.0)
			match j: 
				1: brick.position.x = brick.position.x - 384.0
				2: brick.position.x = brick.position.x - 256.0
				3: brick.position.x = brick.position.x - 128.0
				4: brick.position.x = brick.position.x
				5: brick.position.x = brick.position.x + 128.0
				6: brick.position.x = brick.position.x + 256.0
				7: brick.position.x = brick.position.x + 384.0
				8: brick.global_position.x = brick.global_position.x + 384.0
			brick.modulate = Color.from_hsv(randf(), 0.8, 1.0)
			%BricksManager.add_child.call_deferred(brick)
			

				
