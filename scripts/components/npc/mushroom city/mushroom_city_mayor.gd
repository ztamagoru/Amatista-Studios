@tool
extends NPCQuest3D

# --

@export_group("Deliveries")
@export_subgroup("First Delivery", "first_deliver_")
@export var first_deliver_objective_id : StringName
@export var first_deliver_dialogue_title : String
@export_subgroup("Second Delivery", "second_deliver_")
@export var second_deliver_objective_id : StringName
@export var second_deliver_dialogue_title : String

# --

func interact() -> void:
	if is_quest_accepted() and not is_quest_completed():
		if _try_deliver(first_deliver_objective_id, first_deliver_dialogue_title): return
		if _try_deliver(second_deliver_objective_id, second_deliver_dialogue_title): return
	
	super.interact()

func is_any_objective_completed(objective_id : StringName) -> bool:
	var quest := _get_quest()
	if quest == null: return false
	
	for subquest in quest.subquests:
		if subquest == null: continue
		
		for objective in subquest.objectives:
			if objective == null or objective.id != objective_id: continue
			
			return QuestManager.get_objective_progress(
				subquest.id,
				objective_id
			) >= objective.required_amount
	
	return false

# --

func _try_deliver(objective_id : StringName, dialogue_title : String) -> bool:
	if objective_id.is_empty(): return false
	if not deliver_quest_item(objective_id): return false
	
	if dialogue_handler.dialogue != null and not dialogue_title.is_empty():
		DialogueManager.show_dialogue_balloon(
			dialogue_handler.dialogue,
			dialogue_title,
			[self, dialogue_handler]
		)
	
	return true

# --

func _validate_property(property : Dictionary) -> void:
	super._validate_property(property)
	
	if property.name in [
		"deliver_objective_id",
		"deliver_dialogue_title"
	]:
		property.usage &= ~PROPERTY_USAGE_EDITOR
