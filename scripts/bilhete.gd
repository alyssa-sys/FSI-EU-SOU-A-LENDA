extends Area2D

@export_multiline var texto = ""
var jogador_perto = false


func _process(_delta):
	if jogador_perto and Input.is_action_just_pressed("interagir"):
		if Jogo.caixa_aberta:
			Jogo.esconder_texto()
		else:
			Jogo.mostrar_texto(texto)

func _on_body_entered(body):
	if body.is_in_group("player"):
		jogador_perto = true
		if Jogo.caixa_aberta:
			Jogo.esconder_texto()

func _on_body_exited(body):
	if body.is_in_group("player"):
		jogador_perto = false
