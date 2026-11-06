extends Resource
class_name HealthComponent

@export var MAX_HEALTH : int = 100
var health : int = 100

func Setup():
	health = MAX_HEALTH

func TakeDamage(amount : int, origin : BasePlayer):
	health - amount
	print("current health: " + str(health))
