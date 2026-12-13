extends RigidBody2D

@onready var explode_stream: AudioStreamPlayer2D = $explodeStream


const explosion_scene:Resource = preload("res://Scenes/explosioneffect.tscn")
var Dead:bool = false
var dir = 1
var lifetime = 1
var enabled: bool = true

func _ready() -> void:
	if PlayerDatatPersist.grounded == true:
		apply_impulse(Vector2(dir*300,-300),Vector2(0,0))
	else:
		apply_impulse(Vector2(0,500),Vector2(0,0))
	pass 



func _process(delta: float) -> void:
	lifetime -= delta
	if lifetime <= 0 and enabled:
		explode()

func explode() -> void:
	PlayerDatatPersist.boomb.emit(10,0.5)
	enabled = false
	explode_stream.play()
	for j in 2:
		for i in 2:
			var explosion_instance:Node2D = explosion_scene.instantiate()
			explosion_instance.global_position = Vector2(global_position.x-16+16*i, global_position.y-16+16*j)
			get_parent().add_child(explosion_instance)
	hide()

func die() -> void:
	explode()

func _on_detector_body_entered(body: Node2D) -> void:
	if lifetime > 0:
		body.explode()
		explode()


func _on_explode_stream_finished() -> void:
	queue_free()
