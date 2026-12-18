extends Node

# --

const SAVE_FILE_PATH : String = "user://game.save"

var game_data : Dictionary = {}

# --

func _ready():
	game_data = load_game()
	
	if not game_data.is_empty():
		_migrate_map_state()
		call_deferred("_load_dependent_data")

func _load_dependent_data() -> void:
	QuestManager.load_save_data(game_data.get("quests", {}))
	InventoryManager.load_inventory()
	DiaryEntriesManager.load_diary()

func save_exists() -> bool:
	return FileAccess.file_exists(SAVE_FILE_PATH)

func save_section(section : String, data : Variant) -> void:
	game_data[section] = data
	save_game()

func load_section(section : StringName) -> Dictionary:
	var data = game_data.get(section, {})
	
	if data is Dictionary: return data
	return {}

func load_array_section(section : StringName) -> Array:
	var data = game_data.get(section, {})
	
	if data is Array: return data
	return []

func _migrate_map_state() -> void:
	var map_state = game_data.get("map_state", {})
	var changed : bool = false
	
	if not map_state is Dictionary:
		map_state = {}
		changed = true
	
	for map_name in map_state.keys():
		var map_data = map_state[map_name]
		
		if map_data is Array:
			map_state[map_name] = {
				"trees": map_data
			} 
			changed = true
		elif not map_data is Dictionary:
			map_state[map_name] = {}
			changed = true
	
	if changed:
		game_data["map_state"] = map_state
		save_game()

# --

func save_game() -> void:
	var file := FileAccess.open(SAVE_FILE_PATH, FileAccess.WRITE)
	
	if file == null:
		push_error("SaveManager: Could not open save file.")
		return
	
	file.store_string(JSON.stringify(game_data, "\t"))

func load_game() -> Dictionary:
	if not save_exists(): return {}
	
	var file := FileAccess.open(SAVE_FILE_PATH, FileAccess.READ)
	
	if file == null:
		push_error("SaveManager: Could not open save file.")
		return {}
	
	var json : JSON = JSON.new()
	var error := json.parse(file.get_as_text())
	
	if error != OK:
		push_error("SaveManager: Error parsing save file. Loading empty data.")
		return {}
	
	if not json.data is Dictionary:
		push_error("SaveManager: Invalid save data. Expected Dictionary")
		return {}
	
	return json.data

func delete_save() -> void:
	game_data.clear()
	
	if FileAccess.file_exists(SAVE_FILE_PATH):
		var error := DirAccess.remove_absolute(
			ProjectSettings.globalize_path(SAVE_FILE_PATH)
		)
		if error != OK: push_error("SaveManager: Could not delete save file.")

func new_game() -> void:
	game_data = {
		"current_level": {},
		"map_state": {},
		"inventory": {},
		"diary": { "unlocked_entries": [] },
		"quests": { "states": {} },
		"skills": [],
	}
	save_game()
	_load_dependent_data()
