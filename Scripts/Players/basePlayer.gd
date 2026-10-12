extends CharacterBody3D
class_name BasePlayer

@export var enabled : bool = false
@export var camera : Camera3D

func _ready() -> void:
	if enabled:
		camera.make_current()

func _input(event: InputEvent) -> void:
	if enabled:
		PlayerInput(event)

func PlayerInput(event : InputEvent):
	pass

func SetActive(state : bool):
	enabled = state
	
	if enabled:
		camera.make_current()
	else:
		camera.clear_current()
