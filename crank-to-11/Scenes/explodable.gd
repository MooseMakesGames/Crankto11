extends StaticBody2D

const explosion_scene:Resource = preload("res://Scenes/explosioneffect.tscn")


func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	pass

func explode() -> void:
	var Y = scale.y
	var X = scale.x
	for j in Y*2:
		for i in X*2:
			var explosion_instance:Node2D = explosion_scene.instantiate()
			explosion_instance.global_position = Vector2(global_position.x-16*X+16*i, global_position.y-16*Y+16*j)
			get_parent().add_child(explosion_instance)
	queue_free()
