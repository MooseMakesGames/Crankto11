extends Area2D
@onready var regular_g: StaticBody2D = $RegularG
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var point_light_2d: PointLight2D = $PointLight2D


##Which level are you going too
@export var CrlevelNum:int = 1
##Does the player have bomb by default in this level?
@export var hasBomb:bool = false
##Should camera follow player
@export var CameraFollow: bool = false
##Position to set camera
@export var CameraPosForRoom:Vector2
##Camere limit left if camera follow true
@export var LimitLeft: float
##Camere limit right if camera follow true
@export var LimitRight: float
##Camere limit up if camera follow true
@export var LimitUp: float
##Camere limit down if camera follow true
@export var LimitDown: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	regular_g.hide()
	sprite_2d.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	PlayerDatatPersist.CameraFollow = CameraFollow
	PlayerDatatPersist.LimitLeft = LimitLeft
	PlayerDatatPersist.LimitRight = LimitRight
	PlayerDatatPersist.LimitUp = LimitUp
	PlayerDatatPersist.LimitDown = LimitDown
	
	PlayerDatatPersist.CrankLevel = CrlevelNum
	PlayerDatatPersist.CameraPosForRoom = CameraPosForRoom + Vector2(288,162)
	regular_g.set_collision_layer_value(1,true)
	PlayerDatatPersist.Controls = false
	if hasBomb == true:
		PlayerDatatPersist.giveBomb()
	elif hasBomb == false:
		PlayerDatatPersist.removeBomb()
	PlayerDatatPersist.changeLevel()
