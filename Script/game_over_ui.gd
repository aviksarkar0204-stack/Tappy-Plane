extends Control
const GAME_OVER = preload("res://assets/audio/game_over.wav")
@onready var game_over: Label = $MarginContainer/GameOver
@onready var press_space: Label = $MarginContainer/pressSpace
@onready var delaytimer: Timer = $delaytimer
@onready var score_number: Label = $MarginContainer/ScoreNumber
@onready var sound: AudioStreamPlayer = $sound
var can_restart : bool = false
var _score : int = 0
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("EXIT"):
		GameMnager.load_main_scene()
	elif can_restart and event.is_action_pressed("Jump"):
		ScoreManager.high_score = _score
		GameMnager.load_main_scene()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_score = 0
func _enter_tree() -> void:
	SignalHubs.on_plane_died.connect(_on_plane_on_plane_died)
	SignalHubs.on_point_scored.connect(on_point_scored)
func _on_plane_on_plane_died() -> void:
	sound.stop()
	sound.stream = GAME_OVER
	sound.play()
	game_over.show()
	press_space.hide()
	can_restart = false
	delaytimer.start(3.0)
func _on_delaytimer_timeout() -> void:
	game_over.hide()
	press_space.show()
	can_restart = true
func _process(delta: float) -> void:
	pass
func on_point_scored() -> void:
	sound.play()
	_score += 1
	score_number.text = "%01d" %  _score
	
	
