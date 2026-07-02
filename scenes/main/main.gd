extends Node2D

func _process(_delta: float) -> void:
	"""
	디버그 모드일 때만 R키(Reset) 입력을 처리하여
	릴리즈 빌드에서 오작동 방지
	"""
	if OS.is_debug_build():
		if Input.is_action_just_pressed("ui_reset"):
			get_tree().reload_current_scene()
			print("Scene reloaded")
