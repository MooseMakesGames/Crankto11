extends Node2D


@onready var pause_menu: CanvasLayer = $pauseMenu
@onready var music_s: HSlider = $pauseMenu/MusicS
@onready var sfxs: HSlider = $pauseMenu/SFXS
@onready var returner: Button = $pauseMenu/Returner
@onready var assist_check: CheckButton = $pauseMenu/AssistCheck
var tester:bool = false
var paused:bool = false
var MoveY = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music_s.value = PlayerDatatPersist.MusicVolume
	sfxs.value = PlayerDatatPersist.SFXVolume


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pause_menu.offset.y = MoveY
	if Input.is_action_just_pressed("Pause"):
		paused = !paused
	if paused == true:
		pause()
	else:
		unpause()
	
	PlayerDatatPersist.MusicVolume = music_s.value
	PlayerDatatPersist.SFXVolume = sfxs.value
	if tester:
		PlayerDatatPersist.debugview = true
	else:
		PlayerDatatPersist.debugview = false

func pause() -> void:
	get_tree().paused = true
	var tween = create_tween()
	tween.tween_property(self, "MoveY", 500, 0.3)

func _on_assist_check_pressed() -> void:
	tester = !tester

func unpause() -> void:
	var tweenb = create_tween()
	tweenb.tween_property(self, "MoveY", 0, 0.2)
	await tweenb.finished
	get_tree().paused = false


func _on_returner_pressed() -> void:
	unpause()
