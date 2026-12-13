extends Node

var Bg_Music_node_A: AudioStreamPlayer = null
var Bg_Music_node_B: AudioStreamPlayer = null
var VolumeA:float = 0.3
var VolumeB:float = 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	Bg_Music_node_A = AudioStreamPlayer.new()
	Bg_Music_node_A.stream = load("res://Assets/Sw70s.ogg")
	Bg_Music_node_A.autoplay = true
	Bg_Music_node_A.volume_linear = VolumeA
	add_child(Bg_Music_node_A)
	Bg_Music_node_B = AudioStreamPlayer.new()
	Bg_Music_node_B.stream = load("res://Assets/Clement Panchout _ MW FUP _ Chaotic Boss.ogg")
	Bg_Music_node_B.autoplay = true
	Bg_Music_node_B.volume_linear = VolumeB
	add_child(Bg_Music_node_B)

func _process(delta: float) -> void:
	VolumeA = (PlayerDatatPersist.MusicVolume/100)
	VolumeB = (PlayerDatatPersist.MusicVolume/100)
	Bg_Music_node_A.volume_linear = VolumeA
	Bg_Music_node_B.volume_linear = VolumeB


func Dynamic() -> void:
	var tweenA = create_tween()
	tweenA.tween_property(self,"VolumeA",0,1)
	var tweenB = create_tween()
	tweenB.tween_property(self,"VolumeB",(PlayerDatatPersist.MusicVolume/100),1)

func Chill() -> void:
	var tweenA = create_tween()
	tweenA.tween_property(self,"VolumeA",(PlayerDatatPersist.MusicVolume/100),1)
	var tweenB = create_tween()
	tweenB.tween_property(self,"VolumeB",0,1)
