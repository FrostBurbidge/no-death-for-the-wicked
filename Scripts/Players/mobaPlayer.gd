extends BasePlayer
class_name MobaPlayer

@export var abilities : Array[Ability]
@export var health : HealthComponent

var mesh : MeshInstance3D

func Setup():
	mesh = get_node("Mesh")
	health = health.duplicate(true)
	health.Setup(self)

func HandleMovement(moveVector : Vector3, delta : float):
	if !moveVector:
		return
	
	if mesh:
		mesh.look_at(global_position - moveVector, Vector3.UP)
	
	move_and_collide(moveVector * delta * SPEED)

func PlayerInput(button : Button, inputName : String, delta : float):
	if inputName == "Attack":
		if len(abilities) > 0:
			abilities[0].Use(self)
