extends Node


func _ready() -> void:
	yield(get_tree(), "idle_frame")
	yield(get_tree(), "idle_frame")
	yield(get_tree(), "idle_frame")
	call_deferred("start_staggered_show")


func start_staggered_show():
	yield(get_tree(), "idle_frame")
	SceneManager.fully_visible()
