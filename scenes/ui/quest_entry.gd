extends VBoxContainer
class_name QuestEntry

# --

@export_group("Labels", "label_")
@export var label_title : Label
@export var label_description : Label

@export_group("Objectives", "objectives_")
@export var objectives_container : VBoxContainer
@export var objectives_entry_scene : PackedScene

@export_group("Subquests", "subquests_")
@export var subquests_container : VBoxContainer

# --

func setup(quest_data : Dictionary, entry_scene : PackedScene) -> void:
	label_title.text = quest_data["title"]
	
	label_description.visible = not quest_data["description"].strip_edges().is_empty()
	label_description.text = quest_data["description"]
	
	# --
	
	for child in objectives_container.get_children(): child.queue_free()
	
	for objective_data in quest_data["objectives"]:
		if objective_data["completed"]: continue
		
		var objective_entry : ObjectiveEntry = objectives_entry_scene.instantiate()
		objectives_container.add_child(objective_entry)
		objective_entry.setup(objective_data)
	
	# --
	
	if not quest_data["show_subquests_on_hud"]: return
	
	for subquest_data in quest_data["subquests"]:
		var subquest_entry : QuestEntry = entry_scene.instantiate()
		subquests_container.add_child(subquest_entry)
		subquest_entry.setup(subquest_data, entry_scene)
