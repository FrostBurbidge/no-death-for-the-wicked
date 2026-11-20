extends BasePlayer
class_name RTSPlayer

@export var abilities : Array[Ability]

@export var summonPos : Node3D
@export var enemyBasePos : Node3D

func PlayerInput(button : Button, inputName : String, delta : float):
	if inputName == "Summon":
		if len(abilities) > 0:
			abilities[0].Use(self)
	if inputName == "PlaceBuilding":
		if len(abilities) > 1:
			abilities[1].Use(self)

func HandleMovement(moveVector : Vector3, delta : float):
	move_and_collide(moveVector * delta * SPEED)
