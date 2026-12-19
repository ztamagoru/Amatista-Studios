extends Leaf
class_name LeafIsNavTargetNear

## Checks if [NavigationAgent3D]'s [code]target_position[/code] is
## near the owner.
## 
## Compares owner's [code]velocity lenght[/code] to the distance
## between itself and the [NavigationAgent3D]'s
## [code]target_position[/code].

@onready var npc : NPC3D = owner.get_parent() as NPC3D

func step() -> Result:
	if npc.nav_agent.is_navigation_finished():
		npc.velocity = Vector3.ZERO
		npc.nav_agent.velocity = Vector3.ZERO
		return Result.SUCCESS
	
	return Result.FAILURE
