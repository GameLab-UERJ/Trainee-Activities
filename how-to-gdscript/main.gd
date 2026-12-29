extends Node

signal health_changed(new_health)

var health := 100:
	set(value):
		health = clamp(value, 0, 100)
		health_changed.emit(health)

@export var damage := 15
const GRAVITY = -9.81

enum Alignment { ALLY = 1, NEUTRAL = 0 ,ENEMY = -1 }
@export var unit_alignment : Alignment


@onready var arma: Sprite2D = $Player/Arma

signal leveled_up(msg)

var xp := 0

var chance := 0.2
var chance_pct: int:
	get:
		return chance * 100
	set(value):
		chance = float(value) / 100.0

@export var character_to_kill: Character


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Hello World!")
	$Label.text = "Hello World!" 
	$Label.modulate = Color.GREEN
	var text = "Meaning of life: " + str(42)
	print(text)
	var pi = 3.14
	print(int(pi))
	
	var position = Vector3(3, -10, 5)
	position.x += 2
	print(position)
	
	var result = add(3, 5)
	result = add(result, 10)
	print(result)
	
	# Random 
	var roll = randf()
	if roll <= 0.8:
		print("COMMON ITEM ROLL")
	else: print("RARE ITEM ROLL")
	
	var character_height = randi_range(140, 210)
	print("Personagem tem altura igual a " + str(character_height) + "cm")
	
	# Arrays
	var items: Array[String] = ["Poção", "Pena", "Violino"]
	items[1] = "Meia"
	items[2] = "Cajado"
	items.remove_at(1)
	items.append("Espada Sem Limites")
	# Loops
	for item in items:
		if item.length() > 6:
			print(item)
	var glass := 0.0
	while glass < 0.5:
		glass +=  randf_range(0.01, 0.2)
		print(glass)
	print("Copo meio cheio")
	# Dics
	var players = {
		"Guarda": {"Level": 1, "Health":10},
		"Vilão": {"Level": 50, "Health":150},
		"Chefe": {"Level": 100, "Health":500},
	}
	print(players["Vilão"]["Health"])
	# Enums
	if unit_alignment == Alignment.ENEMY:
		print("Você não é bem vindo!")
	else: print("Bem Vindo!")
	# Match
	match unit_alignment:
		Alignment.ALLY:
			print("Olá amigo")
		Alignment.NEUTRAL:
			print("Paz do senhor parça")
		Alignment.ENEMY:
			print("Vem tranquilo, vem tranquilo, aqui tu toma rapa")
		_:
			print("Mas o que é você? ")
		
	print(arma.get_path())
	
	leveled_up.connect(_on_leveled_up)
	health = -150
	
	print(chance_pct)
	chance = 0.6
	print(chance_pct)
	
	character_to_kill.die()
func _input(event):
	if event.is_action_pressed("my_action"):
		jump()
		$Label.modulate = Color.RED
		health -= 20
		if health <= 0:
			health = 0
			print("FOI DESSA PARA MELHOR")
		elif health <= 50:
			print("MACHUCADO")
		else: print("VC ESTA VIVO")

	if event.is_action_released("my_action"):
		$Label.modulate = Color.BLUE

func jump():
	# adds upwords force
	# play boiioioioiong sound
	# jump anim
	print("JUMP!")
	
func add(num1: int, num2: int) -> int:
	var result = num1 + num2
	return result


func _on_button_pressed() -> void:
	print("DIN DIN")


func _on_timer_timeout() -> void:
	xp += 5
	#print(xp)
	if xp >= 20:
		xp = 0
		leveled_up.emit("NEW LEVEL")

func _on_leveled_up(msg) -> void:
	print(msg)


func _on_health_changed(new_health: Variant) -> void:
	print(new_health)
