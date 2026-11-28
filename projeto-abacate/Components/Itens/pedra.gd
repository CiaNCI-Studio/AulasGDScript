extends Area2D

@export var Valor: int = 1


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GlobalSignals.OnPedraColetada.emit(Valor)
		queue_free()
