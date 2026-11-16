extends Resource
class_name HealthComponent

@export var MAX_HEALTH : int = 100
@export var REMOVE_ON_DIE : bool = false
var health : int = 100
var owner : Node3D

func Setup(o : Node3D):
	health = MAX_HEALTH
	owner = o

func TakeDamage(amount : int, origin : BasePlayer):
	health -= amount
	print("current health: " + str(health))
	if health <= 0 && REMOVE_ON_DIE:
		owner.queue_free()
