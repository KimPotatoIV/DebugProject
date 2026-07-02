extends CanvasLayer

##################################################
@onready var reset_button: Button = \
	$MarginContainer/VBoxContainer/ResetButton
@onready var speed_label: Label = \
	$MarginContainer/VBoxContainer/SpeedLabel
@onready var position_label: Label = \
	$MarginContainer/VBoxContainer/PositionLabel

##################################################
func _ready() -> void:
	"""
	릴리즈 빌드에서는 디버그 UI가 보일 필요가 없으므로 즉시 삭제
	UI 노드는 삭제되어도 게임 로직에 영향을 주지 않으므로 안전
	"""
	if not OS.is_debug_build():
		queue_free()
		return
	
	reset_button.pressed.connect(_on_reset_button_pressed)

##################################################
func _process(_delta: float) -> void:
	"""매 프레임 DebugManager로부터 최신 정보를 받아와 UI 갱신"""
	speed_label.text = \
		"PlayerSpeed: " + str(DebugManager.get_player_move_speed())
	position_label.text = \
		"PlayerPosition: " + str(DebugManager.get_player_position())

##################################################
func _on_reset_button_pressed() -> void:
	"""디버그 모드일 때만 허용되는 씬 초기화 기능"""
	get_tree().reload_current_scene()
	print("Scene reloaded")
