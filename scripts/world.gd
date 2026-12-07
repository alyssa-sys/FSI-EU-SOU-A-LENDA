extends Node2D

enum Fase { DIA, NOITE }

const DURACAO_DIA := 30.0
const DURACAO_NOITE := 30.0
const COR_DIA := Color(1, 1, 1)
const COR_NOITE := Color(0.25, 0.3, 0.5)

var fase: Fase = Fase.DIA
var noite_atual := 0

@onready var timer: Timer = $Timer
@onready var escurecer: CanvasModulate = $CanvasModulate

func _ready():
	timer.timeout.connect(_on_timer_timeout)
	_comecar_dia()

func _comecar_dia():
	fase = Fase.DIA
	controlar_infectados(false)
	timer.start(DURACAO_DIA)
	_transicao(COR_DIA)
	print("Comecou o dia")
	

func _comecar_noite():
	fase = Fase.NOITE
	controlar_infectados(true)
	Jogo.noite_atual += 1
	Jogo.mudou.emit()
	timer.start(DURACAO_NOITE)
	_transicao(COR_NOITE)
	print("Comecou a noite", noite_atual)

func _on_timer_timeout():
	if fase == Fase.DIA:
		_comecar_noite()
	else:
		_comecar_dia()

func _transicao(cor_alvo: Color):
	var tween = create_tween()
	tween.tween_property(escurecer, "color", cor_alvo, 3.0)

func controlar_infectados(visivel: bool):
	var infectados = get_tree().get_nodes_in_group("externo")
	
	for infectado in infectados:
		infectado.visible = visivel
		infectado.set_physics_process(visivel)
		infectado.set_process(visivel)
	
