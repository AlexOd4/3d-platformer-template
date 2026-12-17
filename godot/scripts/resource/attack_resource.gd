class_name AttackResource extends Resource

@export var name: StringName
@export var damage: int
@export var cooldown: float
@export var animation: StringName

const HOLA: int = 0

enum TusMuertos {
	HOLA,
	TUS,
	MUERTOS,
}

## Esto mata Moros
func mata_moros() -> void:
	if name == "Caca":
		pass
	elif damage == 2:
		pass
	
