extends CharacterBody3D

var max_speed : float = 200;
var mouse_speed: float = 0.1;

var yaw_rate: float = 100;

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _physics_process(delta: float) -> void:
	var direction : Vector3 = Vector3.ZERO;
	if Input.is_action_pressed("forward_thrust"):
		direction.z = -1;
	elif Input.is_action_pressed("backward_thrust"):
		direction.z = 1;
	
	if Input.is_action_pressed("strafe-left"):
		direction.x = -1;
	elif Input.is_action_pressed("strafe-right"):
		direction.x = 1;
	
	if Input.is_action_pressed("strafe-up"):
		direction.y = 1;
	elif Input.is_action_pressed("strafe-down"):
		direction.y = -1;
	direction = self.global_basis * direction.normalized()
	velocity = velocity.lerp(direction * max_speed * delta, 0.045); # += direction * max_speed * delta;
	move_and_slide();

func _input(event: InputEvent) -> void:
	var rotation_angles: Vector3 = Vector3.ZERO;
	if event.is_action_pressed("exit"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("click"):
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if Input.is_action_pressed("yaw_left"):
			rotation_angles[1] += yaw_rate * get_process_delta_time();
		elif Input.is_action_pressed("yaw_right"):
			rotation_angles[1] -= yaw_rate * get_process_delta_time();
		if event is InputEventMouseMotion:
			rotation_angles[2] += event.relative.x * mouse_speed;
			rotation_angles[0] += -event.relative.y * mouse_speed;
		
		rotate_object_local(Vector3.FORWARD, deg_to_rad(rotation_angles[2]));
		rotate_object_local(Vector3.RIGHT, deg_to_rad(rotation_angles[0]));
		rotate_object_local(Vector3.UP, deg_to_rad(rotation_angles[1]));
