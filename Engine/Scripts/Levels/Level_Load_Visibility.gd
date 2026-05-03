extends Node

var level_root:Node

func _ready() -> void:
	level_root = get_owner()
	if level_root:
		# Stop EVERYTHING in the level from thinking for a few frames
		_set_nodes_processing(level_root, false)

		yield(get_tree(), "idle_frame")
		yield(get_tree(), "idle_frame")
		yield(get_tree(), "idle_frame")

#		_initialize_heavy_stuff()
		call_deferred("start_staggered_show", level_root)

func _set_nodes_processing(node: Node, active: bool):
	node.set_process(active)
	node.set_physics_process(active)
	for child in node.get_children():
		_set_nodes_processing(child, active)


func _initialize_heavy_stuff() -> void:
	if level_root:
		# Now that the scene is 'digested' by the OS, turn them back on
		_set_nodes_processing(level_root, true)


func start_staggered_show(root):
	var all_meshes = []
	_get_all_meshes_recursive(root, all_meshes)

	if all_meshes.size() == 0:
		SceneManager.fully_visible()
		return

	var chunk_size = 5
	for i in range(0, all_meshes.size(), chunk_size):
		for j in range(i, min(i + chunk_size, all_meshes.size())):
			all_meshes[j].visible = true

		yield(get_tree(), "idle_frame")

	SceneManager.fully_visible()


func _get_all_meshes_recursive(node, list):
	if node is MeshInstance:
		list.append(node)
	for child in node.get_children():
		_get_all_meshes_recursive(child, list)
