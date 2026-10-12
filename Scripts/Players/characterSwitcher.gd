extends Node3D

@export var characterList : Array[BasePlayer]
@export var activeIndex : int = 0

func _ready() -> void:
	for x in range(0, len(characterList)):
		if x == activeIndex:
			characterList[x].SetActive(true)
		else:
			characterList[x].SetActive(false)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("switch_character"):
		characterList[activeIndex].SetActive(false)
		activeIndex += 1
		if activeIndex >= len(characterList):
			activeIndex = 0
		characterList[activeIndex].SetActive(true)
