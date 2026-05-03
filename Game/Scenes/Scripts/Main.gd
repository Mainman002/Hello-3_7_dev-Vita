extends Control

signal transition_time(_time)

var start_time : int = 0
var load_finished_time : int = 0

onready var loading_tr = $Overlay/Loading_TR
onready var animation_player = $Overlay/AnimationPlayer


func _ready() -> void:
	SceneManager.connect("_change_scene", self, "change_scene")
	SceneManager.connect("_fully_visible", self, "fully_visible")
	animation_player.connect("animation_finished", self, "animation_finished")

#	yield(get_tree(), "idle_frame")
#	SceneManager.scene_cache.push_back( load(SceneManager.Scenes["Main_Menu"]) )
#	yield(get_tree(), "idle_frame")
#	SceneManager.scene_cache.push_back( load(SceneManager.Scenes["Blank_3D"]) )
#	yield(get_tree(), "idle_frame")
#	SceneManager.scene_cache.push_back( load(SceneManager.Scenes["Level_01"]) )
#	yield(get_tree(), "idle_frame")
#	print(SceneManager.scene_cache)

	SceneManager.change_scene("Main_Menu")


func change_scene(Scene:String) -> void:
	loading_tr.visible = true
	start_time = OS.get_ticks_msec()
	SceneManager.next_scene = Scene
	animation_player.play("Fade_Out")


func animation_finished(Anim:String) -> void:
	match Anim:
		"Fade_Out":
			# 1. MUST clean up the old scene first
			for child in $Scenes.get_children():
				child.free()

			SceneManager.start_interactive_load()
			var resource = yield(SceneManager.loader, "loading_complete")

			load_finished_time = OS.get_ticks_msec()

			var inst = resource.instance()
			# Note: Don't set inst.visible = false here if the script
			# inside the scene already handles its own visibility
			$Scenes.add_child(inst)

		"Fade_In":
			_calculate_and_display_time()


func _load_scene_interactive(path:String) -> void:
	var loader = ResourceLoader.load_interactive(path)
	if loader == null:
		print("FAILED to start interactive load: ", path)
		return

	while true:
		var err = loader.poll()

		if err == ERR_FILE_EOF:
			break
		elif err != OK:
			print("Load error: ", err)
			return

		yield(get_tree(), "idle_frame")

	var packed = loader.get_resource()
	var inst = packed.instance()
	$Scenes.add_child(inst)


func _calculate_and_display_time():
	var end_time = OS.get_ticks_msec()

	var raw_load = (load_finished_time - start_time) / 1000.0
	var visibility_load = (end_time - load_finished_time) / 1000.0
	var total_time = (end_time - start_time) / 1000.0

	var display_text = "Raw: %ss | Vis: %ss | Total: %ss" % [raw_load, visibility_load, total_time]
	emit_signal("transition_time", display_text)


func fully_visible() -> void:
	loading_tr.visible = false
	animation_player.play("Fade_In")
