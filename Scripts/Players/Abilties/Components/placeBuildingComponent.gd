extends AbilityComponent
class_name  PlaceBuildingComponent

@export var building : PackedScene

func UseComponent(player : BasePlayer):
	if player as RTSPlayer:
		var b = building.instantiate()
		
		b.position = player.position
		b.position.y = 0.5
		if b as Building:
			b.enemyBasePos = player.enemyBasePos
		
		player.get_tree().root.add_child(b)
