@abstract
class_name MovableBody3D extends CharacterBody3D

@export var character_name: StringName = &"None"
@export_range(0.1, 10.0) var mass: float = 1.0
@export_group("movement")
@export var max_velocity: float = 10.0
@export_range(0.1, 5.0) var accel_time: float = 2.0
@export_range(0.1, 5.0) var decel_time: float = 2.0
@export var fordward_reference: Node3D
@onready var accel_velocity: float = max_velocity / accel_time
@onready var decel_velocity: float = max_velocity / decel_time
@export_subgroup("Jump", "jump_")
@export var jump_velocities: PackedFloat32Array = [8.0, 6.0]
@export var jump_cooldown: float = 0.25
@export var jump_on_cooldown: bool
@export var jump_air_control: float = 0.5
@onready var jump_max: int = jump_velocities.size()
@onready var jump_left: int = jump_max
@export_group("Attacks")
@export var attacks: Array[AttackResource]
@onready var has_attacks: bool = attacks.size()

var direction: Vector2
var speed: float
var jumping: bool
var can_jump: bool = true 
var current_athjktack: AttackResource
var jump_control: float = 1.0

func _physics_process(delta: float) -> void:
	if self.is_on_floor():
		jump_left = jump_max
		can_jump = true #this is useful on jump on cooldown
		jump_control = 1.0
	else:
		velocity.y += get_gravity().y * mass * delta
		jump_control = jump_air_control
	if jumping and jump_left and can_jump:
		velocity.y = jump_velocities[jump_max - jump_left]
		jump_left -= 1
		wait_jump_cooldown()
	
	if direction and not self.is_on_floor():
		velocity.x = move_toward(velocity.x, 0.0, .2 * delta)
		velocity.z = move_toward(velocity.z, 0.0, .2 * delta)
	elif direction:
		direction = direction.rotated(-fordward_reference.global_rotation.y).normalized()
		speed = clampf(speed + accel_velocity * delta, 0.0, max_velocity)
		velocity.x = direction.x * speed
		velocity.z = direction.y * speed
	elif not direction and self.is_on_floor():
		speed = 0.0
		velocity.x = move_toward(velocity.x, 0.0, decel_velocity * delta)
		velocity.z = move_toward(velocity.z, 0.0, decel_velocity * delta)
	
	move_and_slide()

func wait_jump_cooldown() -> void:
	can_jump = jump_on_cooldown
	await get_tree().create_timer(jump_cooldown).timeout
	can_jump = not jump_on_cooldown
