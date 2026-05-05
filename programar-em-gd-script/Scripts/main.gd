extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(" Olá mundo!")
	$Label.text = "Olá Mundo!"
	$Label.modulate = Color.AQUAMARINE

func _input(event):
	if event.is_action_pressed("My_Action"):
		$Label.modulate = Color.RED
	if event.is_action_released("My_Action"):
		$Label.modulate = Color.AQUAMARINE
