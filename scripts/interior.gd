extends Node2D
# Cena de interior (igreja, farmácia, casas).
# Ela fica parada num canto vazio do mundo, longe do mapa.
# Quando o jogador passa por uma porta, ele é teletransportado para cá.
# Isso mantém tudo no mesmo mundo: o ciclo de dia e noite, os itens e a vida não reiniciam.

var ponto_retorno := Vector2.ZERO

@onready var entrada: Marker2D = $Entrada
@onready var saida: Area2D = $Saida

func _ready():
	saida.body_entered.connect(_on_saida_body_entered)

func entrar(jogador, retorno: Vector2):
	ponto_retorno = retorno
	jogador.global_position = entrada.global_position

func _on_saida_body_entered(body):
	if body.is_in_group("player"):
		body.global_position = ponto_retorno
