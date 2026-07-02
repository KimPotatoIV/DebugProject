extends CharacterBody2D

##################################################
const MOVE_SPEED: float = 300.0

##################################################
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var direction: float = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * MOVE_SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, MOVE_SPEED)
	
	move_and_slide()
	
	"""캐릭터 상태를 DebugManager에 전달"""
	set_debug_information(velocity.x, global_position)

##################################################
func set_debug_information(speed: float, pos: Vector2) -> void:
	"""릴리즈 빌드에서는 호출 자체를 차단하여 성능 저하 방지"""
	if OS.is_debug_build():
		DebugManager.set_player_move_speed(speed)
		DebugManager.set_player_position(pos)
