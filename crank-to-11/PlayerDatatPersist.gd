extends Node

signal Crank(Level: int)

var LastCheckpoint: Vector2 = Vector2(0,0)
var Dead: bool = false
var HardReset: bool = true
var Controls: bool = true

#Room Data
var Pos: Vector2
var CameraPosForRoom: Vector2
var CrankLevel: int = 1
var lastlevel: int = 0
var CameraFollow: bool = false

func changeLevel() -> void:
	if lastlevel != CrankLevel:
		Crank.emit(CrankLevel)
	else:
		levelChanged()


func levelChanged() -> void:
	lastlevel = CrankLevel
	Controls = true
