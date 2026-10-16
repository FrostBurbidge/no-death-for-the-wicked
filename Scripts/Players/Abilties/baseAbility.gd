extends Resource
class_name Ability

# Basic Info
@export var name : String
@export var description : String

# Functionality
@export var cooldown : float = 0.2
@export var abilityComponents : Array[AbilityComponent]

func Use(player : BasePlayer):
	for x in abilityComponents:
		x.UseComponent(player)
