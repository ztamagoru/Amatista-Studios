extends State

# --

@export var movement_settings : MovementSettings
@export var jump_force : float = 50
@export var jump_ability_mult : float = 2.0

# --

func state_enter() -> void:
	var player := root as Player
	
	var jump_multiplier : float = jump_ability_mult if player.skills["jump"] else 1.0
	player.velocity += Vector3.UP * jump_force * jump_multiplier
	
	var surface := player.visuals.detect_surface()
	AudioManager.on_jump(surface)

func state_phys_process(_delta : float) -> void:
	var player := root as Player
	
	player.movement.move(_delta, movement_settings)
