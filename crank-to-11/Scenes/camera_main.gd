extends Node2D

@onready var camera_2d: Camera2D = $Camera2D

var ShakeIntensity:float = 0.0
var ActiveShakeTime:float = 0.0
var ShakeDecay:float = 5.0
var ShakeTime:float = 0.0
var ShakeTimeSpeed:float = 20.0

var noise = FastNoiseLite.new()



func _ready() -> void:
	global_position = PlayerDatatPersist.CameraPosForRoom
	PlayerDatatPersist.noSmoo.connect(smooOff)
	PlayerDatatPersist.yaSmoo.connect(smooOn)
	PlayerDatatPersist.limit.connect(limit)
	PlayerDatatPersist.limitreset.connect(limitreset)
	PlayerDatatPersist.boomb.connect(ShakeThat)



func _physics_process(delta: float) -> void:
	if PlayerDatatPersist.CameraFollow == true:
		global_position = PlayerDatatPersist.Pos
	elif PlayerDatatPersist.CameraFollow == false:
		global_position = PlayerDatatPersist.CameraPosForRoom
	
	if ActiveShakeTime > 0:
		ShakeTime += delta*ShakeTimeSpeed
		ActiveShakeTime -= delta
		
		camera_2d.offset = Vector2(
			noise.get_noise_2d(ShakeTime, 0) * ShakeIntensity,
			noise.get_noise_2d(0, ShakeTime) * ShakeIntensity
		)
		
		ShakeIntensity = max(ShakeIntensity - ShakeDecay * delta, 0)
	else:
		camera_2d.offset = lerp(camera_2d.offset, Vector2(0,0),10.5*delta)

func smooOff() -> void:
	camera_2d.set_position_smoothing_enabled(false)

func smooOn() -> void:
	camera_2d.set_position_smoothing_enabled(true)

func limit() -> void:
	camera_2d.limit_bottom = PlayerDatatPersist.LimitDown
	camera_2d.limit_top = PlayerDatatPersist.LimitUp
	camera_2d.limit_left = PlayerDatatPersist.LimitLeft
	camera_2d.limit_right = PlayerDatatPersist.LimitRight

func limitreset() -> void:
	camera_2d.limit_bottom = 10000000
	camera_2d.limit_top = -10000000
	camera_2d.limit_left = -10000000
	camera_2d.limit_right = 10000000

func ShakeThat(intensity:int, time:float) -> void:
	randomize()
	noise.seed = randi()
	noise.frequency = 2.0
	
	ShakeIntensity = intensity
	ActiveShakeTime = time
	ShakeTime = 0.0
