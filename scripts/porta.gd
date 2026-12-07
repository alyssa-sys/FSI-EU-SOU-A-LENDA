extends Area2D

@export var interior: Node2D
@export var ponto_retorno: Marker2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player") and interior != null and ponto_retorno != null:
		interior.entrar(body, ponto_retorno.global_position)
