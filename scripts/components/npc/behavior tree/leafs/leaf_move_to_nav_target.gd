extends Leaf
class_name LeafMoveToNavTarget

## Moves owner to it's [NavigationAgent3D]'s [code]target_position[/code]
##
## Owner needs to have a [code]speed[/code] variable declared in order
## to work properly. 

@export var rotation_speed : float = 2.5

@onready var npc : NPC3D = owner.get_parent() as NPC3D

func step() -> Result:
	var next_position = npc.nav_agent.get_next_path_position()
	var direction = (next_position - npc.global_position).normalized()
	
	if not direction.is_zero_approx():
		var desired_velocity = npc.speed * direction
		
		var current_rotation = npc.global_transform.basis.get_rotation_quaternion()
		var target_rotation = npc.basis.looking_at(direction, Vector3.UP).get_rotation_quaternion()
		var new_rotation = current_rotation.slerp(target_rotation, rotation_speed * get_physics_process_delta_time())
		
		npc.global_transform.basis = Basis(new_rotation)
		
		npc.nav_agent.velocity = desired_velocity
	
	if npc.nav_agent.is_navigation_finished():
		npc.nav_agent.velocity = Vector3.ZERO
		return Result.SUCCESS
	
	
	return Result.RUNNING
