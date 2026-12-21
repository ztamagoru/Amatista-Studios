@tool
extends Item
class_name ItemMushroom

# --

enum MushroomType {
	SUNRISE,
	SUNSET,
	NIGHT,
}

# --

@export_group("Mushroom Model")
@export var mushroom_type : MushroomType = MushroomType.SUNRISE:
	set(value):
		mushroom_type = value
		_update_model()

# --

func _ready() -> void:
	if Engine.is_editor_hint():
		_update_model()
		return

	super._ready()
	if not should_initialize: return

# --

func _update_model() -> void:
	var sunrise_model : Node3D = get_node_or_null("MushroomModels/mushroom_sunrise")
	var sunset_model : Node3D = get_node_or_null("MushroomModels/mushroom_sunset")
	var night_model : Node3D = get_node_or_null("MushroomModels/mushroom_night")

	if is_instance_valid(sunrise_model):
		sunrise_model.visible = mushroom_type == MushroomType.SUNRISE

	if is_instance_valid(sunset_model):
		sunset_model.visible = mushroom_type == MushroomType.SUNSET

	if is_instance_valid(night_model):
		night_model.visible = mushroom_type == MushroomType.NIGHT
