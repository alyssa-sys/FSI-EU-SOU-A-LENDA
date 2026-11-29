extends CanvasLayer

@onready var label_ampolas = $HBoxContainer/LabelAmpolas
@onready var label_garrafas = $HBoxContainer/LabelGarrafas
@onready var label_vida = $HBoxContainer/LabelVida

func atualizar():
	label_ampolas.text = "Ampolas: " + str(Jogo.ampolas)
	label_garrafas.text = "Garrafas: " + str(Jogo.garrafas)
	label_vida.text = "Vida: " + str(Jogo.vida)

func _ready():
	atualizar()
	Jogo.mudou.connect(atualizar)
