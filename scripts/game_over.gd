extends Control

@onready var botao: Button = $VBoxContainer/BotaoReiniciar

func _ready():
	botao.pressed.connect(_on_botao_pressed)

func _on_botao_pressed():
	Jogo.resetar()
	get_tree().change_scene_to_file("res://scenes/world.tscn")
