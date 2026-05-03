extends Button

export var next_scene:String

func _pressed() -> void:
	SceneManager.change_scene(next_scene)
