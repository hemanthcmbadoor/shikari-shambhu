extends AnimatableBody2D

# How far to move from the starting spot:
#   Horizontal example: Vector2(280, 0)
#   Vertical lift example: Vector2(0, -300)
@export var move_offset: Vector2 = Vector2(280, 0)

# Seconds to travel one way
@export var travel_time: float = 2.0

# Pause at each end so landing feels fair
@export var wait_time: float = 0.4


func _ready() -> void:
	var start_pos: Vector2 = position
	var end_pos: Vector2 = start_pos + move_offset

	# Run tween in physics step so the player rides smoothly with zero jitter
	var tween: Tween = create_tween()
	tween.set_loops()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)

	tween.tween_property(self, "position", end_pos, travel_time)
	tween.tween_interval(wait_time)
	tween.tween_property(self, "position", start_pos, travel_time)
	tween.tween_interval(wait_time)
