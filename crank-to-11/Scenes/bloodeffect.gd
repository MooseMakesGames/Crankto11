extends CPUParticles2D
@onready var head: CPUParticles2D = $Head
@onready var legs: CPUParticles2D = $Legs



func _ready() -> void:
	emitting = true
	head.emitting = true
	legs.emitting = true


func _process(delta: float) -> void:
	pass


func _on_finished() -> void:
	queue_free()
