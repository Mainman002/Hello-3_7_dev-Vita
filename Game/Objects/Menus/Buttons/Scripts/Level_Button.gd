extends Button

export var next_scene:String


func _ready() -> void:
	connect("focus_entered", self, "_focus_entered")


func _pressed() -> void:
	SceneManager.change_scene(next_scene)
	AssetManager._play_sound( AssetManager.Sounds.Button_Click.pick_random() )


func _focus_entered() -> void:
	AssetManager._play_sound( AssetManager.Sounds.Button_Hover.pick_random() )
