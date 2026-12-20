@tool
extends NPCQuest3D

# --

enum Twin {
	ARMA,
	DILLO,
}

@export_group("Twin")
@export var twin : Twin = Twin.ARMA
@export var objective_id : StringName

# --

func is_arma() -> bool:
	return twin == Twin.ARMA

func is_dillo() -> bool:
	return twin == Twin.DILLO

# --

func is_twin_objective_active() -> bool:
	for subquest in get_active_subquests():
		if QuestManager.can_progress_objective(subquest, objective_id): return true
	
	return false
