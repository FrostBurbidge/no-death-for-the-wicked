extends Node3D
class_name Building

# Time in seconds to spawn an enemy
@export var spawnTime : float = 3

# Enemy to spawn
@export var trooper : PackedScene

@export var enemyBasePos : Node3D

func _ready() -> void:
	SpawnEnemy()


func SpawnEnemy():
	await get_tree().create_timer(spawnTime).timeout
	
	var t = trooper.instantiate()
	
	t.position = position
	t.position.y
	if t as BaseTrooper:
		t.Setup(enemyBasePos)
	
	get_tree().root.add_child(t)
	
	SpawnEnemy()
