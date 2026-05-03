extends Node

# Assign a MeshInstance with your material(s)
export(Array, Material) var materials_to_warm

func _ready():
	var viewport = Viewport.new()
	viewport.disable_3d = false
	viewport.size = Vector2(32, 32)
	add_child(viewport)

	var cam = Camera.new()
	cam.current = true
	viewport.add_child(cam)

	var mesh_instance = MeshInstance.new()
	mesh_instance.mesh = CubeMesh.new()
	viewport.add_child(mesh_instance)

	for mat in materials_to_warm:
		mesh_instance.material_override = mat

		# Force a render
		viewport.update_worlds()
		yield(get_tree(), "idle_frame")
		yield(get_tree(), "idle_frame")

	queue_free()
