extends Control

onready var animation_player = $Overlay/AnimationPlayer


func _ready() -> void:
	SceneManager.connect("_change_scene", self, "change_scene")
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
	SceneManager.next_scene = Scene
	animation_player.play("Fade_Out")


func animation_finished(Anim:String) -> void:
	match Anim:
		"Fade_In":
			get_tree().paused = false
			if SceneManager.next_scene == "Quit":
				get_tree().quit()

		"Fade_Out":
			animation_player.play("Fade_In")
			get_tree().paused = true
			for child in $Scenes.get_children():
				child.queue_free()
			yield(get_tree(), "idle_frame")

			if SceneManager.next_scene != "Quit":
				var cached = SceneManager.get_cached_resource(SceneManager.next_scene)
				if cached:
					# Instant load for cached items
					var inst = cached.instance()
					$Scenes.add_child(inst)
					animation_player.play("Fade_In")
				else:
					# Interactive load for heavy 3D levels
					yield(_load_scene_interactive(SceneManager.Scenes[SceneManager.next_scene]), "completed")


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
