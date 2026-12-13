extends Control

@onready var clicker: AudioStreamPlayer2D = $Clicker


@export var ShowOnEnter: bool = true
@export var HideOnExit: bool  = false

func _ready() -> void:
	if ShowOnEnter == true:
		hide()
	else:
		show()



func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	show()
	if ShowOnEnter:
		clicker.play()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if HideOnExit == true:
		hide()
	else:
		return
