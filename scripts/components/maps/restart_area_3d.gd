extends Area3D
class_name RestartArea3D

# --

@export_group("Restart")
@export var restart_position : Marker3D

@export_group("Fade")
@export var fade_duration : float = 0.25
@export var transition_rect : ColorRect

var is_restarting : bool = false

# --

func _ready() -> void:
	body_entered.connect(_on_body_entered)

# --

func _on_body_entered(body : Node3D) -> void:
	if is_restarting or not body is Player: return
	if not is_instance_valid(restart_position): return
	
	is_restarting = true
	
	await _restart_player(body)
	
	is_restarting = false

# --

func _restart_player(player : Player) -> void:
	var tween := create_tween()
	tween.tween_property(transition_rect, "modulate:a", 1.0, fade_duration)
	await tween.finished
	
	player.global_position = restart_position.global_position
	#player.global_rotation = restart_position.global_rotation
	player.velocity = Vector3.ZERO
	
	tween = create_tween()
	tween.tween_property(transition_rect, "modulate:a", 0.0, fade_duration)
	await tween.finished
	
