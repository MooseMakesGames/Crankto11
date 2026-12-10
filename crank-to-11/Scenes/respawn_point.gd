extends AnimatedSprite2D

@onready var point_light_2d: PointLight2D = $PointLight2D
var opacity:float = 0.24

func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	point_light_2d.color = Color(1,1,1,opacity)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.Dead == false:
		body.RespawnP = global_position
		var tween = create_tween()
		tween.tween_property(self, "opacity", 1, 0.1)
		await tween.finished
		var tweenr = create_tween()
		tweenr.tween_property(self, "opacity", 0.24, 0.1)
	else:
		play("Respawn")
		await animation_finished
		body.Dead = false
