extends Node

##################################################
var player_move_speed: float
var player_position: Vector2

##################################################
func _ready() -> void:
	"""릴리즈 빌드 시 불필요한 프로세스 반복을 즉시 차단하여 성능 최적화"""
	if not OS.is_debug_build():
		set_process(false)
		set_physics_process(false)
		"""
		queue_free()를 사용하면 다른 스크립트에서 호출 시
		오류가 발생하므로, 노드를 유지하되 기능만 차단
		queue_free() -> 사용 X
		"""

##################################################
func get_player_move_speed() -> float:
	return player_move_speed

##################################################
func set_player_move_speed(speed: float) -> void:
	"""디버그 모드일 때만 속도 정보 업데이트"""
	if not OS.is_debug_build():
		return
	
	player_move_speed = snappedf(speed, 0.1)

##################################################
func get_player_position() -> Vector2:
	return player_position

##################################################
func set_player_position(position: Vector2) -> void:
	"""디버그 모드일 때만 좌표 정보 갱신"""
	if not OS.is_debug_build():
		return
	
	player_position = \
		Vector2(snappedf(position.x, 0.1), snappedf(position.y, 0.1))
