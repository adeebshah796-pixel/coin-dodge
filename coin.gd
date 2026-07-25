extends Area2D

func _on_body_entered(body):
	print("SUCCESS! Touched by: ", body.name)
	queue_free()
