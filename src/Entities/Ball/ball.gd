extends CharacterBody2D

const SPEED = 300.0
signal brick_hit(object: Object)
func _ready() -> void:
	velocity = Vector2(1, -1).normalized() * SPEED

func _physics_process(delta: float) -> void:
	move_and_slide()
	if get_slide_collision_count() > 0:
		if get_last_slide_collision().get_collider().is_in_group("brick"):
			brick_hit.emit(get_last_slide_collision().get_collider())
			
		var collision := get_slide_collision(0)
		var normal := collision.get_normal()

		var bounce_dir := velocity.bounce(collision.get_normal()).normalized()
		var tiny_nudge := deg_to_rad(randf_range(-10.0, 10.0))
		velocity = bounce_dir.rotated(tiny_nudge) * SPEED
	
