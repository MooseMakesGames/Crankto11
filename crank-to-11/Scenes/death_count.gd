extends Node2D

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var skull: AnimatedSprite2D = $Skull


func _ready() -> void:
	PlayerDatatPersist.died.connect(countUp)
	rich_text_label.set_text(str(PlayerDatatPersist.DeathCounter))

func _physics_process(delta: float) -> void:
	if skull.frame == 6:
		rich_text_label.set_text(str(PlayerDatatPersist.DeathCounter))

func countUp() -> void:
	skull.play("default")
