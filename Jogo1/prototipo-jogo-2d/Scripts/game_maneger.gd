extends Node

@onready var score_lable: Label = $ScoreLable

var score = 0
func add_point():
	score += 1
	print(score)
	if score < 10:
		score_lable.text = "Parabens pela tentativa! Voce pegou " + str(score) + "/15, voce consegue achar todas?"
	
	elif   score != 15:
		score_lable.text = "Parabens pela jogatina! Voce pegou " + str(score) + "/15, ta quase platinando, vai encarar?"
	
	else:
		score_lable.text = "Parabens pela jogatina! Voce pegou " + str(score) + "/15,voce platinou! Um verdadeiro gamer!"
