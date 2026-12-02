extends StaticBody3D
class_name SickEnvironment

# --

@export var meshes : Array[MeshInstance3D] = []

# --

const transition_time : float = 1.25

var shader_blend : float = 0.0

var is_cured : bool

var level : Map3D

var quest_id : StringName

# --

func set_sick() -> void:
	is_cured = false
	shader_blend = 0.0
	
	for mesh in meshes: mesh.set_instance_shader_parameter("sickness", shader_blend)

func set_healthy() -> void:
	is_cured = true
	shader_blend = 1.0
	
	for mesh in meshes: mesh.set_instance_shader_parameter("sickness", shader_blend)

# --

func _process(delta: float) -> void:
	if not is_cured:
		return
	
	if shader_blend >= transition_time:
		return
	
	shader_blend += transition_time * delta / 5
	for mesh in meshes: mesh.set_instance_shader_parameter("sickness", shader_blend)

func collision():
	if is_cured: return
	if not _can_be_healed(): return
	
	level.make_healthy(self)
	QuestManager.report_event(&"environment_restored")
	AudioManager.on_heal()

func _can_be_healed() -> bool:
	if quest_id == null or quest_id.is_empty(): return true
	return QuestManager.is_accepted(quest_id) and not QuestManager.is_completed(quest_id)
