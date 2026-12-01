extends CharacterBody2D

const SPEED = 100.0
var last_dir = "abajo"

func _physics_process(delta):
	# Vector de -1 a 1 en cada eje, según las flechas
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()

	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			last_dir = "lado"
			$AnimatedSprite2D.flip_h = direction.x < 0
		elif direction.y < 0:
			last_dir = "arriba"
		else:
			last_dir = "abajo"
		$AnimatedSprite2D.play("walk_" + last_dir)
	else:
		$AnimatedSprite2D.play("idle_" + last_dir)
