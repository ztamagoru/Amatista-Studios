extends NPC3D

# --

@export var chicken_models : Array[Node3D] = []

# --

var is_shy : bool
var is_alerted : bool = false

# --

func _ready():
	is_shy = bool(randi_range(0, 1))
	
	var random_index : int = randi_range(0, chicken_models.size() - 1)
	for i in chicken_models.size():
		chicken_models[i].visible = (i == random_index)
	
	nav_agent.velocity_computed.connect(_on_velocity_computed)

func _on_velocity_computed(safe_velocity : Vector3) -> void:
	velocity = safe_velocity
	move_and_slide()
