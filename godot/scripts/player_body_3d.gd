class_name PlayerBody3D extends MovableBody3D

func _process(_delta: float) -> void:
	print("""Velocities: %s
Jump Control: %s
speed: %s
Direction: %s
""" % [self.velocity, self.jump_control, speed, direction])

func _physics_process(delta: float) -> void:
	direction = Vector2(
		Input.get_axis("game_left", "game_right"),
		Input.get_axis("game_up", "game_down"),
	)
	jumping = Input.is_action_just_pressed("game_jump")
	super(delta)
	
