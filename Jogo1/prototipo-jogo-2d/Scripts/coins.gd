extends Area2D

@onready var game_maneger: Node = %GameManeger
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body):
	animation_player.play("new_animation")
	game_maneger.add_point()
	
