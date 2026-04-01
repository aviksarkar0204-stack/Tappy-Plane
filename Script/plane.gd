extends CharacterBody2D
class_name Tappy
var _gravity:float = ProjectSettings.get("physics/2d/default_gravity")
const jump_velocity:float = - 400.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var engine_sound: AudioStreamPlayer = $EngineSound

#signal on_plane_died
func _ready() -> void:
	print(_gravity)
	
func _physics_process(delta: float) -> void:
	velocity.y += _gravity * delta
	if Input.is_action_just_pressed("Jump"):
		velocity.y += jump_velocity
		animation_player.play("Jump")
	if is_on_floor() == true:
		die()
	move_and_slide()
func die() -> void:
	engine_sound.stop()
	animated_sprite_2d.stop()
	set_physics_process(false)
	SignalHubs.on_plane_died.emit()
