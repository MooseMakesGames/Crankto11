extends CanvasLayer

@onready var dial_card: AnimatedSprite2D = $DialCard

func _ready() -> void:
	PlayerDatatPersist.Crank.connect(on_crank)



func _process(delta: float) -> void:
	pass

func on_crank(CrankLevel) -> void:
	show()
	dial_card.play(str(CrankLevel))
	

func _on_dial_card_animation_finished() -> void:
	hide()
	PlayerDatatPersist.levelChanged()
