extends Node

const SCORE_PATH: String = "user://HighScore.txt"

var _high_score: int = 0

var high_score: int:
	get:
		return _high_score
	set(value):
		if value > _high_score:
			_high_score = value
			save_high_score()

func _ready() -> void:
	load_high_score()

func load_high_score() -> void:
	if FileAccess.file_exists(SCORE_PATH):
		var file := FileAccess.open(SCORE_PATH, FileAccess.READ)
		if file:
			var line := file.get_line()
			_high_score = int(line)
			file.close()

func save_high_score() -> void:
	var file := FileAccess.open(SCORE_PATH, FileAccess.WRITE)
	if file:
		file.store_line(str(_high_score))
		file.close()
