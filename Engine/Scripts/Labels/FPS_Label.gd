extends Label

func _ready() -> void:
	Engine.target_fps = 30
	text = str("FPS:\n", 0).pad_zeros(3)

func _process(_delta:float) -> void:
	text = str("FPS:\n", Engine.get_frames_per_second()).pad_zeros(3)
