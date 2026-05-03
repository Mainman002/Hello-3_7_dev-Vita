extends Node
class_name GlobalLoader

signal loading_complete(resource)
signal loading_progress(value)

var loader : ResourceInteractiveLoader
var wait_frames : int = 3

func load_scene(path: String):
	loader = ResourceLoader.load_interactive(path)
	if loader == null:
		return
	wait_frames = 3
	set_process(true)

func _process(_delta):
	if loader == null:
		set_process(false)
		return

	# Slow down the poll for the Vita's 3rd core spike
	if wait_frames > 0:
		wait_frames -= 1
		return
	wait_frames = 1 # Poll every other frame

	var err = loader.poll()

	if err == ERR_FILE_EOF:
		var res = loader.get_resource()
		emit_signal("loading_complete", res)
		loader = null
	elif err == OK:
		var progress = float(loader.get_stage()) / loader.get_stage_count()
		emit_signal("loading_progress", progress)
	else:
		loader = null
