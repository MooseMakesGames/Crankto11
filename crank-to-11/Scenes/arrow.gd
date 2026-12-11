extends Sprite2D



func _ready() -> void:
	hide()

func _physics_process(delta: float) -> void:
	if PlayerDatatPersist.debugview == true:
		show()
	else:
		hide()
