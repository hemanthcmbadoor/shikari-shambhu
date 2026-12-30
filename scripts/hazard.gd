extends Area2D


func _ready() -> void:
	# Listen for any physics body entering this hazard area
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react when the Player touches it (not floor tiles or walls)
	if body.is_in_group("player"):
		# Use call_deferred so Godot safely reloads after the physics step
		get_tree().call_deferred("reload_current_scene")
