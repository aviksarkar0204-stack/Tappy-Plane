extends Node2D
@onready var upper_point: Marker2D = $UpperPoint
@onready var lower_point: Marker2D = $LowerPoint
@onready var timer: Timer = $Timer
@onready var pipe_holder: Node = $PipeHolder
func _enter_tree() -> void:
	SignalHubs.on_plane_died.connect(_on_plane_on_plane_died)
func _on_timer_timeout() -> void:
	spawn()
func spawn() -> void:
	var pipe := preload("res://Scene/pipes.tscn")
	var pipe_initiate := pipe.instantiate()
	#Random upper x and y points
	var min_y = upper_point.global_position.y
	var max_y = lower_point.global_position.y
	var random_y = randf_range(min_y,max_y)
	# Position of X off-screen to the right
	var screen_right = get_viewport_rect().size.x + 100
	pipe_initiate.position = Vector2(screen_right,random_y)
	pipe_holder.add_child(pipe_initiate)
func _on_plane_on_plane_died() -> void:
	print("Plane Died")
	get_tree().paused = true
