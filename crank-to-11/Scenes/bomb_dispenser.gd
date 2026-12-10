extends AnimatedSprite2D


func _ready() -> void:
	play("idle")

func _on_detector_body_entered(body: Node2D) -> void:
	if body.HasBomb == false:
		play("dispense")
		await  animation_finished
		body.HasBomb = true
		play("idle")
