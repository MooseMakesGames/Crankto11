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
var CameraFollow: bool = false

func changeLevel() -> void:
	Crank.emit(CrankLevel)


func levelChanged() -> void:
	Controls = true
