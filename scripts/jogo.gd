extends Node

var ampolas = 0
var garrafas = 0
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
	mudou.emit()

func mostrar_texto(texto):
	caixa_aberta = true
	texto_mostrado.emit(texto)

func esconder_texto():
	caixa_aberta = false
	texto_escondido.emit()
