extends Spatial

export(int) var nodes_per_frame := 5

#func _ready() -> void:
#	pause_mode = Node.PAUSE_MODE_PROCESS # Allows running while tree is paused
#	visible = false
#	call_deferred("_stagger_mesh_visibility")

func _stagger_mesh_visibility() -> void:
	var meshes:Array = []
	var collision_shapes:Array = []
	_collect_instances(self, meshes, collision_shapes)

	# Initial state: Hidden and Disabled
	for m in meshes:
		m.visible = false
#	for s in collision_shapes:
#		s.disabled = true

	yield(get_tree(), "idle_frame")
	yield(get_tree(), "idle_frame")

	visible = true

	# Step 1: Stagger Meshes
	var i := 0
	while i < meshes.size():
		for _j in range(nodes_per_frame):
			if i >= meshes.size(): break
			meshes[i].visible = true
			i += 1
		yield(get_tree(), "idle_frame") # Essential for the Vita bus

	# Step 2: Stagger Collisions
#	var k := 0
#	while k < collision_shapes.size():
#		for _j in range(nodes_per_frame):
#			if k >= collision_shapes.size(): break
#			collision_shapes[k].disabled = false
#			k += 1
#		yield(get_tree(), "idle_frame")

	SceneManager.fully_visible()
	print("Fully activated: ", meshes.size(), " meshes.")

func _collect_instances(node: Node, mesh_out: Array, shape_out: Array) -> void:
	if node is MeshInstance:
		mesh_out.append(node)
#	if node is CollisionShape:
#		shape_out.append(node)

	for c in node.get_children():
		_collect_instances(c, mesh_out, shape_out)
