extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Obsticle:
		body.queue_free()
		Global.obsitcle_deleted.emit()
	print(body.get_class())
