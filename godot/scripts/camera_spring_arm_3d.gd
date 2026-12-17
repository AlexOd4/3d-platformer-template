extends SpringArm3D

@export var mouse_sensivity: float = 0.005

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * mouse_sensivity
		rotation.x -= event.relative.y * mouse_sensivity
