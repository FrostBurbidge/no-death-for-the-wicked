extends AbilityComponent
class_name DamageComponent

@export var damageAmount : float
# Offset of the damage position
@export var damageOffset : Vector3
# Shape of the damage area
@export var damageShape : Shape3D


func UseComponent(player : BasePlayer):
	var collider : CollisionShape3D = CollisionShape3D.new()
	var area : Area3D = Area3D.new()
	area.monitorable = true;
	
	collider.shape = damageShape
	
	var offset : Vector3 = damageOffset
	
	if player as MobaPlayer:
		var basis : Basis = player.mesh.basis
		offset = (damageOffset.x * basis.x) + (damageOffset.y * basis.y) + (damageOffset.z * basis.z)
		collider.rotation = player.mesh.rotation
	
	player.add_child(area)
	area.add_child(collider)
	
	area.global_position = player.global_position + offset
	
	await player.get_tree().create_timer(0.1).timeout

	HandleDamage(area.get_overlapping_bodies(), player)
	
	area.queue_free()

func HandleDamage(hit : Array[Node3D], origin : BasePlayer):
	for x in hit:
		if x != origin:
			if x is BaseTrooper:
				x.healthComponent.TakeDamage(damageAmount, origin)
