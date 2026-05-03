extends Node

# warning-ignore:unused_signal
signal _change_scene(Scene)

const Scenes:Dictionary = {
	## Menus
	"Main_Menu": "res://Game/Scenes/Menus/Main_Menu.tscn",

	## Levels
	"Blank_3D": "res://Game/Scenes/Levels/Blank_3D.tscn",
	"Level_01": "res://Game/Scenes/Levels/Level_01.tscn",
}

var next_scene:String = ""
var scene_cache:Array = []

func _ready() -> void:
	yield(get_tree(), "idle_frame")
	scene_cache.push_back( load(Scenes["Main_Menu"]) )
	yield(get_tree(), "idle_frame")
	scene_cache.push_back( load(Scenes["Blank_3D"]) )
	yield(get_tree(), "idle_frame")
	scene_cache.push_back( load(Scenes["Level_01"]) )
	yield(get_tree(), "idle_frame")
	print(scene_cache)

func get_cached_resource(scene_name: String) -> Resource:
	match scene_name:
		"Main_Menu": return scene_cache[0]
		"Blank_3D": return scene_cache[1]
		"Level_01": return scene_cache[2]
	return null

func change_scene(Scene:String) -> void:
	ResourcePreloader.new()
	next_scene = Scene
	emit_signal("_change_scene", Scene)
