extends BasePlayer

@export var abilities : Array[Ability]

func HandleMovement(moveVector : Vector3, delta : float):
	var mesh : MeshInstance3D = get_node("Mesh")
	
	if mesh:
		mesh.look_at(Vector3(mesh.position.x + moveVector.x, mesh.position.y, mesh.position.z + moveVector.z))
	
	move_and_collide(moveVector * delta * SPEED)

func PlayerInput(button : Button, inputName : String, delta : float):
	if inputName == "Attack":
		if len(abilities) > 0:
			abilities[0].Use(self)
