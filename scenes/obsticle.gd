class_name Obsticle extends AnimatableBody2D

var SPEED := 1000

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta
