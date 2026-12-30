extends Area2D

# Frame indices (0-based): frame 0 is flat/safe, frames 1..5 have spikes out
@export var safe_frames: Array[int] = [0]

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	sprite.frame_changed.connect(_on_frame_changed)
	_on_frame_changed()


func _on_frame_changed() -> void:
	# Disable collision while spikes are retracted so player can walk across safely
	hitbox.set_deferred("disabled", sprite.frame in safe_frames)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().call_deferred("reload_current_scene")
