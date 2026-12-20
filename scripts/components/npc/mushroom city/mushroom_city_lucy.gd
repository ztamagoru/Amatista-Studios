@tool
extends NPCQuest3D

# --

@export_group("Additional Quest")
@export var additional_quest_id : StringName

@export_group("Quest Item")
@export var quest_item_id : ItemResource
@export var quest_item_diary_entry : StringName

# --

func start_city_quests() -> void:
	if not is_quest_accepted(): give_quest()
	if not QuestManager.is_accepted(additional_quest_id):
		QuestManager.accept_quest(additional_quest_id)

func give_fibre_rope() -> void:
	InventoryManager.add_items(quest_item_id)

func is_additional_quest_completed() -> bool:
	return QuestManager.is_completed(additional_quest_id)
