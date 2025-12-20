extends RigidBody3D

@export var engine_force = 40000
@export var turn_torque = 5000
@onready var ground_check: RayCast3D = $GroundCheck
@onready var santa_on_a_sled: Node3D = $"../Santa on a sled"
@onready var camera_pos: Marker3D = $CameraPos
@onready var front_camera: Camera3D = $"../FrontCamera"

var is_on_ground: bool = false
var was_on_ground: bool = false

func _ready() -> void:
	
	$Slide.play()
	LevelManager.reset_santa = global_transform
	LevelManager.reset_camera = $"../FollowCamera".global_transform
func _physics_process(delta: float) -> void:
	ground_check.force_raycast_update()
	is_on_ground = ground_check.is_colliding()
	
	var acceleration_dir = global_transform.basis.z
	var torque_dir = global_transform.basis.y
	var acceleration_force = acceleration_dir * engine_force
	
	if Input.is_action_pressed("accelerate") and is_on_ground:
		apply_central_force(acceleration_force)
	elif Input.is_action_pressed("accelerate") and !is_on_ground:
		apply_central_force(acceleration_force * 0.2)
		
	if Input.is_action_pressed("turn_left"):
		apply_torque(torque_dir * turn_torque)
	
	elif Input.is_action_pressed("turn_right"):
		apply_torque(-torque_dir * turn_torque)
	
	#if Input.is_action_just_pressed("jump") and is_on_ground:
		#apply_central_impulse(global_transform.basis.y * 15000)
	
	if is_on_ground:
		var vel = global_transform.basis.x.dot(linear_velocity) * 0.3
		apply_central_force( -vel * global_transform.basis.x * mass)
	
	santa_on_a_sled.global_transform = lerp(santa_on_a_sled.global_transform, global_transform, 0.6)
	front_camera.global_transform = lerp(front_camera.global_transform, camera_pos.global_transform, 0.6)
	
	handle_sfx()
	
	was_on_ground = is_on_ground

func change_camera(camera):
	if camera == 1:
		$"../FrontCamera".current = true
		$"../FollowCamera".current = false
		$"../Santa on a sled".hide()
		pass
	else:
		$"../FrontCamera".current = false
		$"../FollowCamera".current = true
		$"../Santa on a sled".show()
		pass

func handle_sfx():
	var x = global_transform.basis.z.dot(linear_velocity)
	x = clamp(x, 0, 30)
	$Slide.volume_db = x - 50
	
	if !is_on_ground:
		$Slide.volume_db = -80.0
	
	if is_on_ground and !was_on_ground:
		$GroundHit.play()

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if Input.is_action_just_pressed("reset"):
		$"../AnimationPlayer".play("fade_out")
		await $"../AnimationPlayer".animation_finished
		global_transform = LevelManager.reset_santa
		$"../FollowCamera".global_transform = LevelManager.reset_camera
		change_camera(3)
		angular_velocity = Vector3.ZERO
		linear_velocity = Vector3.ZERO
		$"../AnimationPlayer".play("fade_in")
