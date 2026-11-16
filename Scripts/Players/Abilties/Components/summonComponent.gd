extends AbilityComponent
class_name  SummonComponent

@export var trooper : PackedScene

func UseComponent(player : BasePlayer):
	if player as RTSPlayer:
		var t = trooper.instantiate()
		
		t.position = player.summonPos.position
		if t as BaseTrooper:
			t.Setup(player.enemyBasePos)
		
		player.get_tree().root.add_child(t)
