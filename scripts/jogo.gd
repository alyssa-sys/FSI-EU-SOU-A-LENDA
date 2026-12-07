extends Node

var ampolas = 0
var garrafas = 0
var ingredientes = 0
var ingredientes_coletados: Array[String] = []
var vida = 3
var caixa_aberta = false
var noite_atual = 0

signal mudou
signal texto_mostrado(texto)
signal texto_escondido

func adicionar_item(tipo):
	if tipo == "ampola":
		ampolas += 1
	elif tipo == "garrafa":
		garrafas += 1
	elif tipo in ["base", "estabilizante", "sangue"]:
		if tipo not in ingredientes_coletados:
			ingredientes_coletados.append(tipo)
			ingredientes = ingredientes_coletados.size()
	mudou.emit()

func mostrar_texto(texto):
	caixa_aberta = true
	texto_mostrado.emit(texto)

func esconder_texto():
	caixa_aberta = false
	texto_escondido.emit()

func levar_dano():
	vida -= 1
	mudou.emit()
	if vida <= 0:
		get_tree().change_scene_to_file.call_deferred("res://scenes/game_over.tscn")

func resetar():
	vida = 3
	ampolas = 0
	garrafas = 0
	noite_atual = 0
	mudou.emit()
