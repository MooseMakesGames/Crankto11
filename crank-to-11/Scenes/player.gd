extends CharacterBody2D

signal died()

@onready var flipper: Node2D = $Flipper
@onready var anim: AnimatedSprite2D = $Flipper/AnimatedSprite2D
@onready var bomb: AnimatedSprite2D = $Flipper/Bomb
@onready var throw_p: Node2D = $Flipper/ThrowP


const bomb_scene:Resource = preload("res://Scenes/bomb.tscn")
const blood_scene:Resource = preload("res://Scenes/bloodeffect.tscn")
const SPEED = 135.0
const JUMP_VELOCITY = -320.0
const MaxFallSpeed = 255


@export var HasBomb:bool = true
var controls:bool = true

func _ready() -> void:
	hide()
	if PlayerDatatPersist.Dead == true:
		global_position = PlayerDatatPersist.LastCheckpoint

	PlayerDatatPersist.GiveBomb.connect(GiveBomb)
	PlayerDatatPersist.RemoveBomb.connect(RemoveBomb)

func _physics_process(delta: float) -> void:
	PlayerDatatPersist.Pos = global_position
	controls = PlayerDatatPersist.Controls
	##Debug mode to be removed before publishing.
	if Input.is_action_just_pressed("ui_up"):
		PlayerDatatPersist.debugview = not PlayerDatatPersist.debugview
	##End of Debug Mode
	if is_inside_tree():
		
		if HasBomb == true:
			bomb.show()
		else:
			bomb.hide()
		if PlayerDatatPersist.Dead == true:
			hide()
			if Input.is_action_just_pressed("ui_accept"):
				if PlayerDatatPersist.HardReset == true:
					respawn_hard()
				elif PlayerDatatPersist.HardReset == false:
					respawn_soft()
		elif PlayerDatatPersist.Dead == false:
			show()
			movement(delta)
			move_and_slide()
	else:
		return

func animation_manager(dir) -> void:
	if is_on_floor():
		if dir and controls == true:
			anim.play("Run")
		else:
			anim.play("Idle")
	else:
		if anim.animation != "Jump" and anim.animation != "Fall":
			anim.play("Jump")
	if dir < 0:
		flipper.scale.x = -1
	elif dir > 0:
		flipper.scale.x = 1
	
	if anim.animation == "Run":
		if anim.frame == 2:
			pass

func movement(delta: float) -> void:
	if not is_on_floor():
		PlayerDatatPersist.grounded = false
		velocity += get_gravity() * delta
		if velocity.y >= MaxFallSpeed:
			velocity.y = MaxFallSpeed
	else:
		PlayerDatatPersist.grounded = true
		
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction and controls == true:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if Input.is_action_just_pressed("ui_accept") and controls == true:
		if !HasBomb:
			if is_on_floor():
				velocity.y = JUMP_VELOCITY
		elif HasBomb:
			throwBomb()
			
	animation_manager(direction)

func throwBomb() -> void:
	var bomb_instance:Node2D = bomb_scene.instantiate()
	bomb_instance.global_position = throw_p.global_position
	if flipper.scale.x == -1:
		bomb_instance.dir = -1
	get_parent().add_child(bomb_instance)
	HasBomb = false

func respawn_hard() -> void:
	set_physics_process(false)
	get_tree().reload_current_scene()

func respawn_soft() -> void:
	global_position = PlayerDatatPersist.LastCheckpoint

func GiveBomb() -> void:
	HasBomb = true

func RemoveBomb() -> void:
	HasBomb = false

func die() -> void:
	PlayerDatatPersist.DeathCounter += 1
	PlayerDatatPersist.died.emit()
	var blood_instance:Node2D = blood_scene.instantiate()
	blood_instance.global_position = global_position
	get_parent().add_child(blood_instance)
	PlayerDatatPersist.Dead = true

func _on_animated_sprite_2d_animation_finished() -> void:
	if anim.animation == "Jump":
		anim.play("Fall")
