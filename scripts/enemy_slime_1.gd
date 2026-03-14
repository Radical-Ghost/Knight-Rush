extends Node2D

const SPEED = 60

var DIRECTION = 1 

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_2d_right: RayCast2D = $RayCast2DRight
@onready var ray_cast_2d_left: RayCast2D = $RayCast2DLeft

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_cast_2d_right.is_colliding():
		var collider = ray_cast_2d_right.get_collider()
		
		if not collider.is_in_group("Player"):
			DIRECTION = -1
			animated_sprite.flip_h = true
		
	if ray_cast_2d_left.is_colliding():
		var collider = ray_cast_2d_left.get_collider()
		
		if not collider.is_in_group("Player"):
			DIRECTION = 1
			animated_sprite.flip_h = false
		
	position.x += DIRECTION * SPEED * delta
