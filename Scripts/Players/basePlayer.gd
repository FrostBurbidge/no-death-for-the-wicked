extends CharacterBody3D
class_name BasePlayer

@export var enabled : bool = false
@export var camera : Camera3D
@export var uiRoot : Control
@export var buttonDict : Dictionary[Button, String]
@export var SPEED : float = 20.0

# Movement
@export var joystick : VirtualJoystick
var joyVector : Vector3

func _ready() -> void:
	Setup()
	
	if enabled:
		camera.make_current()
		uiRoot.visible = true
	else:
		uiRoot.visible = false

func Setup():
	pass

func PlayerInput(button : Button, inputName : String, delta : float):
	print(inputName)

func HandleMovement(moveVector : Vector3, delta : float):
	pass

func _physics_process(delta: float) -> void:
	if enabled:
		
		for button : Button in buttonDict.keys():
			if button.button_pressed:
				PlayerInput(button, buttonDict[button], delta)
				button.button_pressed = false
				if button is AbilityButton:
					button.StartCooldown()

		joyVector = Vector3.ZERO
		
		if Input.is_action_pressed("ui_left"):
			joyVector.x = -Input.get_action_strength("ui_left")
		elif Input.is_action_pressed("ui_right"):
			joyVector.x = Input.get_action_strength("ui_right")
		
		if Input.is_action_pressed("ui_up"):
			joyVector.z = -Input.get_action_strength("ui_up")
		elif Input.is_action_pressed("ui_down"):
			joyVector.z = Input.get_action_strength("ui_down")
		
		HandleMovement(joyVector, delta)

func SetActive(state : bool):
	enabled = state
	
	if enabled:
		camera.make_current()
		uiRoot.visible = true
	else:
		camera.clear_current()
		uiRoot.visible = false
