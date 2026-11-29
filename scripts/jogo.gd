extends Node

var ampolas = 0
var garrafas = 0
var vida = 3

signal mudou

func adicionar_item(tipo):
	if tipo == "ampola":
		ampolas += 1
	elif tipo == "garrafa":
		garrafas += 1
	mudou.emit()
