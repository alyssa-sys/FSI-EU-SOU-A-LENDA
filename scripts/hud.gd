extends CanvasLayer

@onready var label_ampolas = $HBoxContainer/LabelAmpolas
@onready var label_garrafas = $HBoxContainer/LabelGarrafas
@onready var label_vida = $HBoxContainer/LabelVida
@onready var caixa = $Panel
@onready var texto_caixa = $Panel/MarginContainer/Label
@onready var label_noite = $HBoxContainer/LabelNoite
@onready var label_ingredientes = $HBoxContainer/LabelIngredientes

func atualizar():
	label_ampolas.text = "Ampolas: " + str(Jogo.ampolas)
	label_garrafas.text = "Garrafas: " + str(Jogo.garrafas)
	label_ingredientes.text = "Ingredientes:" + str(Jogo.ingredientes) + "/3"
	label_vida.text = "Vida: " + str(Jogo.vida)
	label_noite.text = "Noite: " + str(Jogo.noite_atual)

func mostrar_texto(texto):
	texto_caixa.text = texto
	caixa.visible = true

func esconder_texto():
	caixa.visible = false

func _ready():
	atualizar()
	Jogo.mudou.connect(atualizar)
	Jogo.texto_mostrado.connect(mostrar_texto)
	Jogo.texto_escondido.connect(esconder_texto)
