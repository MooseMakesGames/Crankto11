extends Node2D

var follow:bool = false


func _ready() -> void:
	pass



func _process(delta: float) -> void:
	if follow == true:
		global_position = PlayerDatatPersist.Pos
	else:
		global_position = PlayerDatatPersist.CameraPosForRoom
