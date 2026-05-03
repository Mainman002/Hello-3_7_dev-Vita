extends Node


export var next_scene:String

func _process(_delta:float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if next_scene:
			SceneManager.change_scene(next_scene)
