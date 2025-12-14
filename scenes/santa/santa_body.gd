extends RigidBody3D

@export var engine_force = 25000
@export var turn_torque = 5000

func _physics_process(delta: float) -> void:
	var acceleration_dir = global_transform.basis.z
	var torque_dir = global_transform.basis.y
	var acceleration_force = acceleration_dir * engine_force
	
	if Input.is_action_pressed("accelerate"):
		apply_central_force(acceleration_force)
		
	if Input.is_action_pressed("turn_left"):
		apply_torque(torque_dir * turn_torque)
	
	elif Input.is_action_pressed("turn_right"):
		apply_torque(-torque_dir * turn_torque)

	var vel = global_transform.basis.x.dot(linear_velocity) * 0.8
	apply_central_force( -vel * global_transform.basis.x * mass)
