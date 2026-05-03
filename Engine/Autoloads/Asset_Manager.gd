extends Node


const Sounds:Dictionary = {
		"Button_Hover": [
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Navigation/back_style_2_001.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Navigation/back_style_2_002.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Navigation/back_style_2_003.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Navigation/back_style_2_004.wav"),
		],

		"Button_Click": [
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Clicks/confirm_style_4_001.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Clicks/confirm_style_4_002.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Clicks/confirm_style_4_003.wav"),
			preload("res://Audio/Sounds/SFX_Pack_1/Button_Clicks/confirm_style_4_005.wav"),
		],
	}

const Objects:Dictionary = {
		"Sound_Player": preload("res://Engine/Objects/Audio/Sound_Player.tscn"),
	}


func _play_sound( _stream:AudioStream, _bus:String = "Sounds", _autoplay:bool = true ) -> void:
	var new_sound:Node = Objects.Sound_Player.instance()
	get_tree().root.add_child(new_sound)
	new_sound._play_stream(
		_stream,
		_bus,
		_autoplay
		)
