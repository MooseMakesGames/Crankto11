extends AnimatedSprite2D

@onready var point_light_2d: PointLight2D = $PointLight2D
@export var HardRespawn:bool = true
## Will give bomb on respawn if true but will not take bomb if false
@export var giveBomb: bool = false
## Will take bomb if true
@export var takeBomb: bool = false
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D

var opacity:float = 0.24


func _process(delta: float) -> void:
	if HardRespawn == true:
		point_light_2d.color = Color(0,1,1,opacity)
		cpu_particles_2d.color = Color(0,1,1)
	elif HardRespawn == false:
		point_light_2d.color = Color(1,1,0,opacity)
		cpu_particles_2d.color = Color(1,1,0)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if PlayerDatatPersist.Dead == false:
		PlayerDatatPersist.LastCheckpoint = global_position
		PlayerDatatPersist.HardReset = HardRespawn
		var tween = create_tween()
		tween.tween_property(self, "opacity", 1, 0.1)
		await tween.finished
		var tweenr = create_tween()
		tweenr.tween_property(self, "opacity", 0.24, 0.1)
	else:
		play("Respawn")
		if giveBomb == true:
			PlayerDatatPersist.giveBomb()
		if takeBomb == true:
			PlayerDatatPersist.removeBomb()
		await animation_finished
		PlayerDatatPersist.Dead = false
