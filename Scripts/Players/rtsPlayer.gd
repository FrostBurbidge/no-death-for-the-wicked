extends BasePlayer




func HandleMovement(moveVector : Vector3, delta : float):
	move_and_collide(moveVector * delta * SPEED)
