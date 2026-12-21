extends Interactable
class_name PuzzleOffering

# --

@export_group("Puzzle")
@export var required_items : Array[ItemResource] = []
@export var item_slots : Array[Marker3D] = []
@export var item_visual_scenes : Array[PackedScene] = []
@export var reward_item : ItemResource
@export var reward_item_mesh : Node3D

@export_group("Animation")
@export var anim_player : AnimationPlayer
@export var completed_animation : StringName

@export_group("Quest", "quest_")
@export var quest_id : StringName
@export var quest_objective_id : StringName

@export_group("Dialogues")
@export var missing_1_dialogue : String = ""
@export var missing_2_dialogue : String = ""
@export var missing_3_dialogue : String = ""

@export_group("Save")
@export var save_id : StringName
@export var map_id : StringName 

@export_group("Timer")
@export var close_chest_timer : Timer
@export var close_chest_wait : float = 5.0 

# --

var placed_items : Array[ItemResource] = []
var placed_item_indices : Array[int] = []
var puzzle_completed : bool = false

# --

func _ready() -> void:
	super._ready()
	_load_state()

func interact() -> void:
	if puzzle_completed:
		_execute_dialogue(self, "completed")
		return
	
	if not _is_objective_available():
		_execute_dialogue(self, "idle")
		return
	
	var available_indices : Array[int] = []
	
	for i in range(required_items.size()):
		var item = required_items[i]
		var placed_count : int = placed_item_indices.count(i)
		
		if placed_count > 0: continue
		if InventoryManager.get_amount(item) > 0:
			available_indices.append(i)
	
	if available_indices.is_empty():
		_show_missing_message()
		return
	
	var selected_index : int = available_indices.pick_random()
	var selected_item = required_items[selected_index]
	
	if not InventoryManager.remove_item(selected_item): return
	
	placed_item_indices.append(selected_index)
	placed_items.append(selected_item)
	
	_place_item_visual(selected_index)
	
	_save_state()
	
	if placed_item_indices.size() >= required_items.size(): _complete_puzzle()

# --

func _complete_puzzle() -> void:
	Globals.player.input.change_input_mode(null, false)
	
	puzzle_completed = true
	can_interact = false
	
	if anim_player == null: return
	if anim_player.has_animation(completed_animation):
		anim_player.play(completed_animation)
		
		# acá metés el sonido de que se abre el cofre
		AudioManager.open_chest()
		await anim_player.animation_finished
	
	close_chest_timer.start(close_chest_wait)
	await get_tree().create_timer(0.75).timeout
	
	AudioManager.on_pick_item()
	InventoryManager.add_items(reward_item)
	QuestManager.report_item_collected(reward_item.id)
	
	Globals.player.input.change_input_mode(null, true)
	
	_execute_dialogue(self, "pickup")
	
	_save_state()

func _show_missing_message() -> void:
	var missing_count : int = required_items.size() - placed_item_indices.size()
	
	match missing_count:
		1: _execute_dialogue(self, missing_1_dialogue)
		2: _execute_dialogue(self, missing_2_dialogue)
		3: _execute_dialogue(self, missing_3_dialogue)
		_: print("Missing items: ", str(missing_count))

func _place_item_visual(item_index : int) -> void:
	var slot_index : int = placed_items.size() - 1
	
	if slot_index < 0 or slot_index >= item_slots.size(): return
	if item_index < 0 or item_index >= item_visual_scenes.size(): return
	
	var visual_scene : PackedScene = item_visual_scenes[item_index]
	if visual_scene == null: return
	
	var visual : Node3D = visual_scene.instantiate() as Node3D
	
	if visual == null: return
	
	item_slots[slot_index].add_child(visual)
	visual.transform = Transform3D.IDENTITY

# --

func _is_objective_available() -> bool:
	if QuestManager.database == null: return false
	
	var quest : QuestResource = QuestManager.database.get_quest(quest_id)
	if quest == null: return false
	
	return QuestManager.can_progress_objective(quest, quest_objective_id)

# --

func _save_state() -> void:
	var map_state : Dictionary = SaveManager.load_section("map_state")
	var map_data : Dictionary = map_state.get(String(map_id), {})
	
	map_data[String(save_id)] = {
		"placed_items": placed_item_indices,
		"completed": puzzle_completed
	}
	
	map_state[String(map_id)] = map_data
	
	SaveManager.save_section("map_state", map_state)

func _load_state() -> void:
	var map_state : Dictionary = SaveManager.load_section("map_state")
	var map_data : Dictionary = map_state.get(String(map_id), {})
	
	var saved_data : Dictionary = map_data.get(String(save_id), {})
	
	if saved_data.is_empty(): return
	
	placed_item_indices = saved_data.get("placed_items", [])
	puzzle_completed = saved_data.get("completed", false)
	
	for item_index in placed_item_indices: _place_item_visual(item_index)
	
	if puzzle_completed: can_interact = false

# --

func _on_close_timer_timeout() -> void:
	if anim_player == null: return
	if anim_player.has_animation(completed_animation):
		anim_player.play_backwards(completed_animation)
