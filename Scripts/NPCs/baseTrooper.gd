extends CharacterBody3D
class_name BaseTrooper

@export var SPEED : float = 5.0
@export var healthComponent : HealthComponent

var navAgent : NavigationAgent3D

@export var targetObject : Node3D

func Setup(target : Node3D) -> void:
	navAgent = get_node("NavAgent")
	targetObject = target
	navAgent.set_target_position(target.global_position)
	healthComponent = healthComponent.duplicate(true)
	healthComponent.Setup(self)

func _physics_process(delta: float) -> void:
	var destination = navAgent.get_next_path_position()
	var localDestination = destination - global_position
	var direction = localDestination.normalized()
	
	velocity = direction * SPEED
	move_and_slide()
