extends Interactable
class_name SimonSays

# --

@export var tiles : Array[SimonTile] = []
@export var exit_area : Area3D

@export_group("Sequence")
@export var min_sequence_lenght : int = 2
@export var max_sequence_lenght : int = 8
@export var sequence_increment : int = 2

@export_group("Quest")
@export var quest_id : StringName
@export var objective_id : StringName
@export var event_id : StringName
@export var puzzle_music_duration : float = 24.0
# --

var sequence : Array[SimonTile] = []
var player_index : int = 0

var showing_sequence : bool = false
var is_playing : bool = false
var game_won : bool = false

var previous_music : String = ""

const COLOR_NOTES := {
	SimonTile.TileColor.YELLOW: "Si",
	SimonTile.TileColor.BLUE: "La",
	SimonTile.TileColor.PINK: "Sol",
	SimonTile.TileColor.GREEN: "Mi"
}

# --

func _ready() -> void:
	super._ready()
	
	for tile in tiles:
		tile.stepped_on.connect(_on_tile_stepped)
	
	exit_area.body_exited.connect(_on_body_exited)
	exit_area.set_deferred("monitoring", false)
	
	QuestManager.quest_state_changed.connect(_on_quest_state_changed)
	QuestManager.objective_progress_changed.connect(_on_objective_progress_changed)
	
	_update_quest_state()

# --

func interact() -> void:
	if not can_interact or is_playing or game_won: return
	_start_game()

# --

func _start_game():
	print("STARTING SIMON SAYS")
	
	if tiles.is_empty(): return
	
	# no sé si es que vas a agregar un sonido para cuando empieza
	# el simon dice
	
	is_playing = true
	previous_music = AudioManager._current_music
	AudioManager.stop_music()
	can_interact = false
	sequence.clear()
	player_index = 0
	
	exit_area.set_deferred("monitoring", true)
	
	for i in min_sequence_lenght:
		_add_sequence_step()
	
	_show_sequence()

# --

func _add_sequence_step() -> void:
	sequence.append(tiles.pick_random())

func _show_sequence() -> void:
	showing_sequence = true
	
	print("NEW SEQUENCE")
	
	for tile in sequence:
		if not is_playing: return
	
		AudioManager.on_simon_tile(COLOR_NOTES[tile.tile_color])
	
		# para que sea más fácil, llamá al audiomanager para el efecto de cada tile
		# podés usar tile.TileColor, que te devuelve alguno de estos:
		# { YELLOW, BLUE, PINK, GREEN }
		# ya te dejé cada tile seteado con su color, solo tenés que poner esos nombres
		# en el audiomanager o no sé cómo los vas a llamar xd 
		
		await tile.set_lit(true)
		await get_tree().create_timer(0.5).timeout
		
		if not is_playing:
			await tile.set_lit(false)
			return
		
		await tile.set_lit(false)
		
		await get_tree().create_timer(0.2).timeout
	
	if not is_playing: return
	player_index = 0
	showing_sequence = false

# --

func _on_tile_stepped(tile : SimonTile) -> void:
	if not is_playing or showing_sequence: return
	if player_index >= sequence.size(): return
	
	if tile == sequence[player_index]: _correct_tile(tile)
	else: _lose_game()

# --

func _correct_tile(tile : SimonTile) -> void:
	showing_sequence = true
	
	AudioManager.on_simon_tile(COLOR_NOTES[tile.tile_color])
	
	await tile.set_lit(true)
	await get_tree().create_timer(0.15).timeout
	await tile.set_lit(false)
	
	if not is_playing: return
	
	player_index += 1
	
	if player_index >= sequence.size(): _round_completed()
	else: showing_sequence = false

# --

func _round_completed() -> void:
	if sequence.size() >= max_sequence_lenght:
		_win_game()
		return
	
	await get_tree().create_timer(0.5).timeout
	
	if not is_playing: return
	
	var steps : int = mini(sequence_increment, max_sequence_lenght -sequence.size())
	for i in steps: _add_sequence_step()
	
	_show_sequence()

# --

func _win_game():
	if not is_playing: return
	
	print("GAME WON")
	
	is_playing = false
	showing_sequence = false
	game_won = true
	
	exit_area.set_deferred("monitoring", false)
	
	for tile in tiles:
		tile.set_lit(false)
	
	# sonidito de que ganó
	AudioManager.correct_puzzle()
	AudioManager.play_music("simon_says")
	
	_report_event()
	
	await get_tree().create_timer(puzzle_music_duration, false).timeout
	
	if AudioManager._current_music != "simon_says": return
	
	if previous_music != "":
		AudioManager.play_music(previous_music)
	else:
		AudioManager.stop_music()
	
	_update_quest_state()

func _lose_game() -> void:
	if not is_playing: return
	
	print("GAME LOST")
	
	is_playing = false
	showing_sequence = false
	_update_quest_state()
	
	# sonidito de que perdió
	AudioManager.incorrect_puzzle()
	if previous_music != "":
		AudioManager.play_music(previous_music)
	
	exit_area.set_deferred("monitoring", false)
	
	for tile in tiles:
		tile.set_lit(false)

# --

func _on_body_exited(body : Node3D) -> void:
	if not body.is_in_group("player"): return
	if not is_playing: return
	
	_lose_game()

# --

func _update_quest_state() -> void:
	can_interact = _is_objective_available() and not game_won
	set_deferred("monitoring", can_interact)

func _is_objective_available() -> bool:
	if not QuestManager.has_quest(quest_id): return false
	
	var quest := QuestManager.database.get_quest(quest_id)
	return QuestManager.can_progress_objective(quest, objective_id)

func _on_quest_state_changed(changed_quest_id : StringName) -> void:
	if changed_quest_id != quest_id: return
	_update_quest_state()

func _on_objective_progress_changed(changed_quest_id : StringName, changed_objective_id : StringName, _progress : int, _required : int) -> void:
	if changed_quest_id != quest_id: return
	if changed_objective_id != objective_id: return
	_update_quest_state()

func _report_event() -> void:
	if event_id == &"": return
	if not _is_objective_available(): return
	
	QuestManager.report_event(event_id)
