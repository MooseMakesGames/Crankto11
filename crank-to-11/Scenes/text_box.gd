extends Control



func _ready() -> void:
	hide()



func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	show()
