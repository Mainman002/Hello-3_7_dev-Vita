extends Node

signal _change_scene(Scene)
signal _fully_visible()

#onready var cache_scenes:Array = [
#	preload("res://Game/Scenes/Menus/Main_Menu.tscn"),
#	preload("res://Game/Scenes/Levels/Blank_3D.tscn"),
#	preload("res://Game/Scenes/Levels/Level_01.tscn"),
#	]

const Scenes:Dictionary = {
	## Menus
	"Main_Menu": "res://Game/Scenes/Menus/Main_Menu.tscn",
	"Settings": "res://Game/Scenes/Menus/Settings.tscn",

	## Levels
	"Blank_3D": "res://Game/Scenes/Levels/Blank_3D.tscn",
	"Level_01": "res://Game/Scenes/Levels/Level_01.tscn",
	"2D": "res://Game/Scenes/Levels/2D.tscn",
	}

var cache:Dictionary = {}

#var cache_objects:Dictionary = {
#	## Materials
#	"Cube_Material": preload("res://Assets/Shaders/Cube.material"),
#	"Simplified_Material": preload("res://Assets/Shaders/Simplified_Material.material"),
#
#	## Meshes
#	"Cube": preload("res://Game/Objects/Bodies/Cube.tscn"),
#	"Floor": preload("res://Game/Objects/Bodies/Floor.tscn"),
#	}

var next_scene:String = ""
# Create the loader as a child node so it has access to the SceneTree
onready var loader = GlobalLoader.new()


func _ready():
	add_child(loader)

#	for _scene in cache_scenes:
#		get_scene(_scene.resource_path)
#		yield(get_tree(), "idle_frame")
#		yield(get_tree(), "idle_frame")
#		yield(get_tree(), "idle_frame")
#		yield(get_tree(), "idle_frame")
#		yield(get_tree(), "idle_frame")


func change_scene(Scene:String) -> void:
	if not Scene == "Quit":
		if Scene in Scenes:
			next_scene = Scene

	emit_signal("_change_scene", Scene)


func start_interactive_load():
	if not next_scene == "Quit":
		get_scene(Scenes[next_scene])
		loader.load_scene(Scenes[next_scene])
	else:
		get_tree().quit()


func get_scene(path: String) -> PackedScene:
	if cache.has(path):
		return cache[path]

	# If not in cache, load it (perhaps interactively)
	var res = load(path)
	cache[path] = res
	return res


func fully_visible() -> void:
	emit_signal("_fully_visible")


