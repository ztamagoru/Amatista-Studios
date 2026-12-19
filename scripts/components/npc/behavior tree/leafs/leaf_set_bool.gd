extends Leaf
class_name LeafSetBool

## Changes owner's desired bool value.

@export var property_name : String
@export var turn_to : bool

@onready var npc : NPC3D = owner.get_parent() as NPC3D

func step() -> Result:
	npc.set(property_name, turn_to)
	return Result.SUCCESS
