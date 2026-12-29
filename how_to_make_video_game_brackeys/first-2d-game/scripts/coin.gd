extends Area2D
@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound



func _on_body_entered(_body):
	game_manager.add_point()
	pickup_sound.play()
	visible = false
	await get_tree().create_timer(0.3).timeout
	queue_free()
