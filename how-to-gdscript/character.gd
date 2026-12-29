class_name Character

extends Node

@export var profession: String
@export var health: int

var chest := Equipament.new()
var legs := Equipament.new()

func _ready():
	chest.armor = 20
	print(chest.armor)
	print(legs.weight)

func die():
	health = 0
	print(profession + " morreu.")

class Equipament:
	var armor := 50
	var weight := 5
