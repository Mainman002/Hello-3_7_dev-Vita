extends AudioStreamPlayer

func _ready() -> void:
	connect("finished", self, "finished_playing")

func _play_stream( _stream:AudioStream, _bus:String = "Master", _playing:bool = true ) -> void:
	stream = _stream
	bus = _bus
	playing = _playing

func finished_playing() -> void:
	queue_free()
