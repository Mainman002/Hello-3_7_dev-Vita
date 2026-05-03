extends Spatial


func _ready() -> void:
	Engine.target_fps = 30
	

func _process(delta:float) -> void:
	rotate_y( 0.5 * delta )
	
	if Input.is_action_just_pressed("ui_cancel"):
		SceneManager.change_scene("Main_Menu")
