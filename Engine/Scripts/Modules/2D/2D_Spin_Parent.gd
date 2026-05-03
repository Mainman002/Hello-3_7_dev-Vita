extends Node

var was_visible:bool = false

func _process(delta:float) -> void:
	if get_parent().is_visible_in_tree():
		if not was_visible:
			get_parent().rect_rotation = 0.0
			was_visible = true

		get_parent().rect_rotation += 120.0 * delta
	else:
		was_visible = false
