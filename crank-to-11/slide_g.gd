extends StaticBody2D

const explosion_scene:Resource = preload("res://Scenes/explosioneffect.tscn")

@onready var collision_shape_2d: CollisionShape2D = $Detector/CollisionShape2D
@onready var detector: Area2D = $Detector
@onready var death_zone_l: Area2D = $DeathZoneGroup/DeathZoneL
@onready var death_zone_r: Area2D = $DeathZoneGroup/DeathZoneR
@onready var death_zone_u: Area2D = $DeathZoneGroup/DeathZoneU
@onready var death_zone_group: Node2D = $DeathZoneGroup



var targetPos:Vector2

@export var XChange:float = 100
@export var YChange:float = 100
## 1 for base size, 2 for slight overlap, 1.6 to match block width exactly
@export var DetectZoneXScale:float = 1
## 1 for base size
@export var DetectZoneYScale:float = 1
## Time in seconds to complete the motion, also will be used as time to return to start if active
@export var timeS:float = 0.1
## Offset of detection zone left or right + = right - = left
@export var detecOffsetX:float = 0
## Offset of detection zone up or down + = down - = up
@export var detecOffsetY:float = 0
## Change X value first than Y *if not selected then will tween both x and y at once, only xFirst or yFirst not both
@export var xFirst:bool = false
## Change Y value first than X *if not selected then will tween both x and y at once, only xFirst or yFirst not both
@export var yFirst:bool = false
## Time for x when xFirst or yFirst is enabled
@export var timeX:float = 0.1
## Time for y when xFirst or yFirst is enabled
@export var timeY:float = 0.1
##Return to start after finished
@export var ReturnToStart:bool = false
##How long to wait before returning
@export var WaitTime:float = 0.2
## How many times will the trap repeat if return to start is active, 0 will deactivate after one go
@export var RepeatTimes:int = 0
## Activate or deactivate killing upon touching the top of the object
@export var deathzoneU:bool = false
## Activate or deactivate killing upon touching the left of the object
@export var deathzoneL:bool = false
## Activate or deactivate killing upon touching the right of the object
@export var deathzoneR:bool = false
## Activate Deathzone after tween is finished requires deathzones to be turned on
@export var deathZoneOnTweenEnd:bool = false
## Removes Deathzone after tween is finished requires deathzones to be turned on
@export var deathZoneOffTweenEnd:bool = false
## Can Be blown up, aka exploadable
@export var exploadable:bool = false
## Hides to start, will be visible once tween starts also wont be touchable until tween starts
@export var HiddenAtStart:bool = false

var ogpos:Vector2
var RepeatCount:int = 0


func _ready() -> void:
	targetPos.x = position.x+XChange
	targetPos.y = position.y+YChange
	collision_shape_2d.scale.x = DetectZoneXScale
	collision_shape_2d.scale.y = DetectZoneYScale
	collision_shape_2d.position.x = detecOffsetX
	collision_shape_2d.position.y = detecOffsetY - 46.5
	ogpos = position
	
	if HiddenAtStart == true:
		hide()
		set_collision_layer_value(1,false)
		death_zone_u.Active = false
		death_zone_l.Active = false
		death_zone_r.Active = false
	else:
		show()
	
	if exploadable == true:
		set_collision_layer_value(3, true)
	
	if deathzoneU == false:
		death_zone_u.Active = false
	if deathzoneL == false:
		death_zone_l.Active = false
	if deathzoneR == false:
		death_zone_r.Active = false
	
	if deathZoneOnTweenEnd == true:
		death_zone_u.Active = false
		death_zone_l.Active = false
		death_zone_r.Active = false

func _on_detector_body_entered(body: Node2D) -> void:
	if RepeatCount <= RepeatTimes:
		show()
		set_collision_layer_value(1,true)
		if deathZoneOnTweenEnd == false:
			if deathzoneU == true:
				death_zone_u.Active = true
			if deathzoneL == true:
				death_zone_l.Active = true
			if deathzoneR == true:
				death_zone_r.Active = true
			
		if xFirst == false and yFirst == false:
			var tween = create_tween()
			tween.tween_property(self, "global_position", targetPos, timeS)
			
			await tween.finished
			turnOnDeathZone()
			if ReturnToStart:
				returnHome()
		if xFirst == true:
			var tweenx = create_tween()
			tweenx.tween_property(self, "global_position", Vector2(targetPos.x,global_position.y), timeX)
			await tweenx.finished
			var tweeny = create_tween()
			tweeny.tween_property(self, "global_position", Vector2(global_position.x,targetPos.y), timeY)
			
			await tweeny.finished
			turnOnDeathZone()
			if ReturnToStart:
				returnHome()
		if yFirst == true:
			var tweeny = create_tween()
			tweeny.tween_property(self, "global_position", Vector2(global_position.x,targetPos.y), timeY)
			await tweeny.finished
			var tweenx = create_tween()
			tweenx.tween_property(self, "global_position", Vector2(targetPos.x,global_position.y), timeX)
			
			await tweenx.finished
			turnOnDeathZone()
			if ReturnToStart:
				returnHome()

func turnOnDeathZone() -> void:
	if deathZoneOnTweenEnd:
		if deathzoneU == true:
			death_zone_u.Active = true
		if deathzoneL == true:
			death_zone_l.Active = true
		if deathzoneR == true:
			death_zone_r.Active = true
	if deathZoneOffTweenEnd:
			death_zone_u.Active = false
			death_zone_l.Active = false
			death_zone_r.Active = false

func returnHome() -> void:
	var tweenT = create_tween()
	tweenT.tween_property(self,"position",global_position,WaitTime)
	if deathZoneOnTweenEnd == true:
		death_zone_u.Active = false
		death_zone_l.Active = false
		death_zone_r.Active = false
		
	await tweenT.finished
	var tweenh = create_tween()
	tweenh.tween_property(self,"global_position",ogpos,timeS)
	RepeatCount += 1
	

func explode() -> void:
	var Y = scale.y
	var X = scale.x
	for j in Y*2:
		for i in X*2:
			var explosion_instance:Node2D = explosion_scene.instantiate()
			explosion_instance.global_position = Vector2(global_position.x-16*X+16*i, global_position.y-16*Y+16*j)
			get_parent().add_child(explosion_instance)
	queue_free()
