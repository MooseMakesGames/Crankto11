extends CanvasLayer

@onready var dial: AnimatedSprite2D = $Dial

func _ready() -> void:
	hide()
	PlayerDatatPersist.Crank.connect(on_crank)



func _process(delta: float) -> void:
	pass

func on_crank(CrankLevel) -> void:
	show()
	dial.play(str(CrankLevel))
	




func _on_dial_animation_finished() -> void:
	hide()
	PlayerDatatPersist.levelChanged()
