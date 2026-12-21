extends NPC3D

# --

@export var chicken_models : Array[Node3D] = []

# --

var is_shy : bool
var is_alerted : bool = false

# --

func _ready() -> void:
	is_shy = bool(randi_range(0, 1))
	
	var random_index : int = randi_range(0, chicken_models.size() - 1)
	for i in chicken_models.size():
		chicken_models[i].visible = (i == random_index)
	
	super._ready()
