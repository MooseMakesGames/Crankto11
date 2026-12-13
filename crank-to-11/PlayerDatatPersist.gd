extends Node

signal Crank(Level: int)
signal GiveBomb()
signal RemoveBomb()
signal noSmoo()
signal yaSmoo()
signal limit()
signal limitreset()
signal died()
signal boomb(intensity:int, time:float)

var MusicVolume:float = 20.0
var SFXVolume = 100
var LastCheckpoint: Vector2 = Vector2(44,228)
var Dead: bool = false
var HardReset: bool = true
var Controls: bool = true
var debugview: bool = false
var DeathCounter: int = 0
var grounded: bool = true

#Room Data
var Pos: Vector2
var CameraPosForRoom: Vector2 = Vector2(290, 162)
var CrankLevel: int = 1
var lastlevel: int = 0
var CameraFollow: bool = false
var LimitLeft: float
var LimitRight: float
var LimitUp: float
var LimitDown: float

func changeLevel() -> void:
	if CameraFollow == true:
		limit.emit()
	elif CameraFollow == false:
		limitreset.emit()
	if lastlevel != CrankLevel:
		yaSmoo.emit()
		Crank.emit(CrankLevel)
	else:
		noSmoo.emit()
		levelChanged()
	if CrankLevel == 7 or CrankLevel == 11:
		MusicManager.Dynamic()
	else:
		MusicManager.Chill()
	lastlevel = CrankLevel

func levelChanged() -> void:
	Controls = true

func removeBomb() -> void:
	RemoveBomb.emit()

func giveBomb() -> void:
	GiveBomb.emit()
