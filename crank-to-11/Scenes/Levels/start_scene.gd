extends Node2D
@onready var ob: Button = $UI/Options/OB
@onready var sb: Button = $UI/Start/SB
@onready var qb: Button = $UI/QUIt/QB
@onready var music_s: HSlider = $UI/MusicS
@onready var sfxs: HSlider = $UI/SFXS
@onready var assist_check: CheckButton = $UI/AssistCheck
@onready var ui: CanvasLayer = $UI
@onready var returner: Button = $UI/Returner


var tester:bool = false


func _ready() -> void:
	music_s.value = PlayerDatatPersist.MusicVolume
	sfxs.value = PlayerDatatPersist.SFXVolume



func _process(delta: float) -> void:
	PlayerDatatPersist.MusicVolume = music_s.value
	PlayerDatatPersist.SFXVolume = sfxs.value
	if tester:
		PlayerDatatPersist.debugview = true
	else:
		PlayerDatatPersist.debugview = false


func _SB() -> void:
	get_tree().change_scene_to_file("res://Scenes/Levels/level_1.tscn")


func _OB() -> void:
	var tweenA = create_tween()
	tweenA.tween_property(ui,"offset",Vector2(0,400),0.1)


func _QB() -> void:
	get_tree().quit()

func _ASSP() -> void:
	tester = not tester


func _on_returner_pressed() -> void:
	var tweenB = create_tween()
	tweenB.tween_property(ui,"offset",Vector2(0,0),0.1)
