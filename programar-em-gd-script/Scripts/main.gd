extends Node

enum Aligment { ALLY, NEUTRAL, ENEMY }

@export var my_aligment : Aligment

func _ready() -> void:
	match my_aligment:
		Aligment.ALLY:
			print("Olá, amigo")
		Aligment.NEUTRAL:
			print("Eu vim em paz")
		Aligment.ENEMY:
			print("Prove minha ira!")
		
	
