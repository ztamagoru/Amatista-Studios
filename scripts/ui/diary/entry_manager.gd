extends Control

# --

@export var plant_entry_template : Control
@export var npc_entry_template : Control
@export var item_entry_template : Control
@export var default_entry : Control

@export_group("Pages Buttons", "button_")
@export var button_previous_page : Button
@export var button_next_page : Button

# --

var index : int = 0
var current_cat : StringName

# --

func change_tab(new_cat : StringName):
	index = 0
	current_cat = new_cat
	
	update_entry()

func update_entry():
	if DiaryEntriesManager.collection.is_empty():
		await DiaryEntriesManager.diary_loaded
	
	var entries : Array = DiaryEntriesManager.collection[current_cat]
	
	if entries.is_empty():
		_show_default_entry()
		return
	
	default_entry.visible = false
	
	if current_cat == &"npc":
		npc_entry_template.visible = true
		npc_entry_template.update_entry(index)
	elif current_cat == &"plants":
		plant_entry_template.visible = true
		plant_entry_template.update_entry(index)
	elif current_cat == &"items":
		item_entry_template.visible = true
		item_entry_template.update_entry(index)

# --

func _show_default_entry() -> void:
	plant_entry_template.visible = false
	npc_entry_template.visible = false
	item_entry_template.visible = false
	default_entry.visible = true
	
	button_previous_page.visible = false
	button_next_page.visible = false

# --

func _on_previous_page_button_pressed() -> void:
	index -= 1
	AudioManager.on_page_turn()
	update_entry()

func _on_next_page_button_pressed() -> void:
	index += 1
	AudioManager.on_page_turn()
	update_entry()
