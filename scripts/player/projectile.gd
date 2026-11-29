extends RigidBody3D
class_name Projectile

# --

@export var flight_time : float = 1
@export var arch_height : float = 5

# --

var _trail_particles_scene_path = load("res://scenes/components/vfx/particles/projectile_particles_trail.tscn")
var _trail_particles_node : GPUParticles3D

var _colission_particles_scene_path = load("res://scenes/components/vfx/particles/projectile_particles_colission.tscn")

# --

func _ready() -> void:
	_trail_particles_node = _trail_particles_scene_path.instantiate() as GPUParticles3D
	_trail_particles_node.target_projectile = self
	
	get_parent().add_child(_trail_particles_node)
	
	_trail_particles_node.global_position = self.global_position
	_trail_particles_node.restart()
	_trail_particles_node.set_deferred("emitting", true)
	
	tree_exited.connect(_trail_particles_node.projectile_collided)

# --

func shoot(source_pos : Vector3, target_pos : Vector3) -> void:
	global_position = source_pos
	AudioManager.on_shoot()
	
	# Conseguimos la dirección hacia el target
	# Y la multiplicamos por 1.1 para hacer que le atine mejor el proyectil
	var start_pos := global_position
	var delta_pos := target_pos - start_pos
	delta_pos *= 1.1
	
	# Conseguimos la velocidad horizontal
	var hor_vel := Vector3(delta_pos.x, 0.0, delta_pos.z) / flight_time
	
	# Conseguimos la altura maxima que vamos a alcanzar
	var height = delta_pos.y + arch_height
	
	# Calculamos cuanto de la gravedad vamos a necesitar modificar para lograr
	# el height y el speed que queremos
	# Usamos la equación de proyectiles. De fisica.
	var required_gravity = (8.0 * height - 4.0 * delta_pos.y) / (flight_time * flight_time)
	var ver_vel := sqrt(2.0 * required_gravity * height)
	
	# Modificamos la gravedad
	# (SI, zarpado)
	var default_gravity: float = -get_gravity().y
	gravity_scale = required_gravity / default_gravity
	
	# Seteamos nuestra velocidad final
	linear_velocity = Vector3(hor_vel.x, ver_vel, hor_vel.z)

# --

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("sick_environment"): body.collision()
	#else: AudioManager.on_not_heal()
	
	_trigger_collision_particles()
	queue_free()

func _on_hitbox_area_entered(area: Area3D) -> void:
	if area is HurtBox:
		area.hit()

# --

func _trigger_collision_particles() -> void:
	var _colission_particles_node = _colission_particles_scene_path.instantiate()
	
	get_parent().add_child(_colission_particles_node)
	
	_colission_particles_node.global_position = self.global_position
	_colission_particles_node.restart()
	_colission_particles_node.finished.connect(func() -> void: queue_free())
	_colission_particles_node.set_deferred("emitting", true)
