extends Spatial

export var object:String
export var wait_override:float

func _ready() -> void:
	randomize()

	if not wait_override:
		yield(get_tree().create_timer( rand_range(0.5, 3.0) ), "timeout")
	else:
		yield(get_tree().create_timer( wait_override ), "timeout")

	call_deferred("spawn")


func spawn() -> void:
	if not SceneManager.cache_objects.has(object):
		print("Failed to spawn: Null Object: ", object)
		return

	var _object:Node = SceneManager.cache_objects[object].instance()
	print( "Spawning: ", _object.name )
	add_child(_object)
