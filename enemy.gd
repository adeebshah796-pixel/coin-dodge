extends Area2D

@export var speed: float = 100.0
var direction: int = 1

@onready var wall_detector = $RayCast2D

func _process(delta):
	# Turn around if hitting a wall
	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.target_position.x *= -1

	# Move left or right
	position.x += direction * speed * delta
