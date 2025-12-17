extends Area3D

func _on_body_entered(body: Node3D) -> void:
	if body.has_method("change_camera"):
		if is_in_group("first_person_camera"):
			body.change_camera(1)
		elif is_in_group("third_person_camera"):
			body.change_camera(3)
	pass # Replace with function body.
