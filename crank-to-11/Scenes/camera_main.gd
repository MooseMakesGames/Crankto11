extends Node2D

@onready var camera_2d: Camera2D = $Camera2D


func _ready() -> void:
	global_position = PlayerDatatPersist.CameraPosForRoom
	PlayerDatatPersist.noSmoo.connect(smooOff)
	PlayerDatatPersist.yaSmoo.connect(smooOn)
	PlayerDatatPersist.limit.connect(limit)
	PlayerDatatPersist.limitreset.connect(limitreset)



func _process(delta: float) -> void:
	if PlayerDatatPersist.CameraFollow == true:
		global_position = PlayerDatatPersist.Pos
	elif PlayerDatatPersist.CameraFollow == false:
		global_position = PlayerDatatPersist.CameraPosForRoom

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
