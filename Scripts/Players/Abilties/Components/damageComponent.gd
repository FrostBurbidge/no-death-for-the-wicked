extends AbilityComponent
class_name DamageComponent

@export var damageAmount : float
# Size of the hitbox
@export var damageRange : float
# Axes to apply the range to
@export var damageRangeAxes : Vector3
# Offset of the damage position
@export var damageOffset : Vector3
# Shape of the damage area
@export var damageShape : Shape3D


func UseComponent(player : BasePlayer):
	var collider : CollisionShape3D = CollisionShape3D.new()
	
	collider.shape = damageShape
	
	collider.global_position = player.global_position
	player.add_child(collider)
