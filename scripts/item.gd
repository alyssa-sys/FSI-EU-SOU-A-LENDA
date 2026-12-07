extends Area2D

@export var tipo = "ampola"

func _ready():
	if tipo == "ampola":
		$Sprite2D.region_rect = Rect2(64, 48, 16, 16)
	elif tipo == "garrafa":
		$Sprite2D.region_rect = Rect2(0, 48, 16, 16)
	elif tipo == "base":
		$Sprite2D.region_rect = Rect2(20, 50, 9, 13)
	elif tipo == "estabilizante":
		$Sprite2D.region_rect = Rect2(52, 50, 9, 13)
	elif tipo == "sangue":
		$Sprite2D.region_rect = Rect2(36, 50, 9, 13)

func _on_body_entered(body):
	if body.is_in_group("player"):
		Jogo.adicionar_item(tipo)
		queue_free()
