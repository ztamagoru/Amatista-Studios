extends StaticBody3D
class_name SimonTile

# --

signal stepped_on(tile : SimonTile)

# --

enum TileColor {
	YELLOW,
	BLUE,
	PINK,
	GREEN,
}

# --

@export var stepping_area : Area3D
@export var tile_color : TileColor = TileColor.YELLOW

@export_group("Lights")
@export var light_source : OmniLight3D
@export var light_energy : float = 2.0
@export var transition_duration : float = 0.25

# --

var is_lit : bool = false
var light_tween : Tween
var tween_id : int = 0

# --

func _ready() -> void:
	stepping_area.body_entered.connect(_on_body_entered)
	light_source.light_energy = 0.0

# --

func _on_body_entered(body : Node3D) -> void:
	if body is Player:
		stepped_on.emit(self)

# --

func set_lit(value : bool) -> void:
	if is_lit == value: return
	
	is_lit = value
	tween_id += 1
	
	var current_tween_id : int = tween_id
	
	if light_tween and light_tween.is_running(): light_tween.kill()
	light_tween = create_tween()
	
	var target_energy : float = light_energy if is_lit else 0.0
	
	light_tween.tween_property(
		light_source, "light_energy", target_energy, transition_duration
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	
	await light_tween.finished
	
	if current_tween_id != tween_id: return
