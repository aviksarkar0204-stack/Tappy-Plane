extends Node2D
@onready var lesar: Area2D = $Lesar
const SCROLL_SPEED := 100.0
func _physics_process(delta: float) -> void:
	position.x -= SCROLL_SPEED * delta
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	die()
func die() -> void:
	set_process(false)
	queue_free()
func _on_pipe_body_entered(body: Node2D) -> void:
	if body is Tappy:
		print(body)
		body.die()
func _on_lesar_body_entered(body: Node2D) -> void:
	if body is Tappy:
		lesar.body_entered.disconnect(_on_lesar_body_entered)
		SignalHubs.on_point_scored.emit()
