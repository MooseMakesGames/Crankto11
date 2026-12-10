extends Area2D
var Active:bool = true

func _on_body_entered(body: Node2D) -> void:
	if PlayerDatatPersist.Dead == false and Active == true:
		body.die()
