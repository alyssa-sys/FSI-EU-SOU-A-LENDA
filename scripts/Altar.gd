extends Area2D

var jogador_perto = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(_delta):
	if jogador_perto and Input.is_action_just_pressed("interagir"):

		# Se a caixa estiver aberta, fecha
		if Jogo.caixa_aberta:
			Jogo.esconder_texto()

		# Se tiver os 3 ingredientes, abre o final bom
		elif Jogo.ingredientes >= 3:
			get_tree().change_scene_to_file("res://scenes/final_bom.tscn")

		# Se faltarem ingredientes, mostra um aviso
		else:
			var faltam = 3 - Jogo.ingredientes
			Jogo.mostrar_texto("Ainda faltam " + str(faltam) + " ingredientes do antidoto!")


func _on_body_entered(body):
	if body.is_in_group("player"):
		jogador_perto = true


func _on_body_exited(body):
	if body.is_in_group("player"):
		jogador_perto = false
		if Jogo.caixa_aberta:
			Jogo.esconder_texto()
