extends CharacterBody2D

@export var speed: float = 300.0 # 300 pixels por segundo


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction: float = Input.get_axis("left", "right")
	velocity.x = direction * speed
	move_and_slide()
