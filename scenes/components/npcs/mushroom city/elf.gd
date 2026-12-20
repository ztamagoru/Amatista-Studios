extends NPC3D

# --

@export var elf_models : Array[Node3D] = []

# --

var is_shy : bool
var is_alerted : bool = false

# --

func _ready():
	is_shy = bool(randi_range(0, 1))
	speed = randf_range(2.0, 5.0)
	
	var random_index : int = randi_range(0, elf_models.size() - 1)
	for i in elf_models.size():
		elf_models[i].visible = (i == random_index)
	
	nav_agent.velocity_computed.connect(_on_velocity_computed)

func _on_velocity_computed(safe_velocity : Vector3) -> void:
	velocity = safe_velocity
	move_and_slide()
