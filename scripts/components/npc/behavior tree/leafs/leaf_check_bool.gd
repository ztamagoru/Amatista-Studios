extends Leaf
class_name LeafCheckBool

## Checks owner's desired bool value.

@export var property_name : String
@export var expected_value : bool = true

@onready var npc : NPC3D = owner.get_parent() as NPC3D

func step() -> Result:
	return Result.SUCCESS if npc.get(property_name) == expected_value else Result.FAILURE
