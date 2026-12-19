extends Map3D

var _in_city := false

func map_start() -> void:
	AudioManager.stop_music()
	AudioManager.stop_ambience()
	if _in_city:
		AudioManager.play_music("mushroom_city")
	else:
		AudioManager.play_music("mushroom")

	super.map_start()

func _on_music_zone_entered(body: Node3D) -> void:
	if body.name == "Player":
		_in_city = true
		AudioManager.play_music("mushroom_city")

func _on_music_zone_exited(body: Node3D) -> void:
	if body.name == "Player":
		_in_city = false
		AudioManager.play_music("mushroom")


func _process(_delta: float) -> void:
	if Input.is_key_pressed(KEY_P): QuestManager.accept_quest(&"heal_mushroom_city")
