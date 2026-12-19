@tool
extends MeshInstance3D
class_name FoliageBillboard

# --

enum GrassType {
	TYPE_01,
	TYPE_02,
	TYPE_03,
}

# --

@export var grass_type : GrassType = GrassType.TYPE_01:
	set(value):
		grass_type = value
		generate_grass()

var grass_01 = load("res://assets/models/levels/ambient/grass_01.png")
var grass_02 = load("res://assets/models/levels/ambient/grass_02.png")
var grass_03 = load("res://assets/models/levels/ambient/grass_03.png")

# --

func _ready() -> void:
	generate_grass()

func generate_grass() -> void:
	if not is_node_ready(): return
	
	var textures = [grass_01, grass_02, grass_03]
	var texture = textures[grass_type]
	
	var quad : QuadMesh = QuadMesh.new()
	quad.size = Vector2(1.0,1.0)
	
	var material : StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_texture = texture
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
