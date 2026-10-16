extends Button
class_name AbilityButton

@export var Cooldown : float = 1.0

var initialText : String

var onCooldown = false
var cooldownTimer = 0.0

func _ready() -> void:
	initialText = text

func _process(delta: float) -> void:
	
	if onCooldown:
		cooldownTimer -= delta
		text = str(round(cooldownTimer * 10) / 10)
		
		if cooldownTimer <= 0:
			onCooldown = false
			text = initialText
			disabled = false

func StartCooldown():
	cooldownTimer = Cooldown
	onCooldown = true
	disabled = true
