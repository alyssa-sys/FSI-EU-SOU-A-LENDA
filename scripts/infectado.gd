extends CharacterBody2D

enum Estado { PERSEGUINDO, DORMINDO, PATRULHANDO, INVESTIGANDO }

const VELOCIDADE = 35.0
const DISTANCIA_PERSEGUICAO = 120.0
const DISTANCIA_PERCEBE = 50.0

var alvo = null
var current_dir = "down"
var pode_machucar = true
var estado: Estado = Estado.PERSEGUINDO
var ponto_barulho = Vector2.ZERO
var tempo_espera = 0.0

@onready var sprite = $AnimatedSprite2D
@onready var timer_sono: Timer = $TimerSono

func _ready():
	alvo = get_tree().get_first_node_in_group("player")
	timer_sono.timeout.connect(_acordar)

func _physics_process(delta):
	if estado == Estado.DORMINDO:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	if alvo == null:
		return
	var distancia = global_position.distance_to(alvo.global_position)
	
	if estado == Estado.INVESTIGANDO:
		investigar_ponto(delta, distancia)
	else:
		perseguir(distancia)
	if distancia < 14 and pode_machucar:
		machucar_jogador()
	move_and_slide()
	
	if distancia <= DISTANCIA_PERSEGUICAO:
		var direcao = (alvo.global_position - global_position).normalized()
		velocity = direcao * VELOCIDADE
		
		if abs(direcao.x) > abs(direcao.y):
			if direcao.x < 0:
				current_dir = "left"
			else:
				current_dir = "right"
		else:
			if direcao.y < 0:
				current_dir = "up"
			else:
				current_dir = "down"
		play_anim(1)
	else:
		velocity = Vector2.ZERO
		play_anim(0)
	if distancia < 14 and pode_machucar:
		machucar_jogador()
	move_and_slide()

func perseguir(distancia):
	if distancia <= DISTANCIA_PERSEGUICAO:
		var direcao = (alvo.global_position - global_position).normalized()
		velocity = direcao * VELOCIDADE
		atualizar_direcao(direcao)
		play_anim(1)
	else:
		velocity = Vector2.ZERO
		play_anim(0)

func investigar_ponto(delta, distancia_jogador):
	if distancia_jogador < DISTANCIA_PERCEBE:
		estado = Estado.PERSEGUINDO
		return

	var distancia = global_position.distance_to(ponto_barulho)
	if distancia > 6:
		var direcao = (ponto_barulho - global_position).normalized()
		velocity = direcao * VELOCIDADE
		atualizar_direcao(direcao)
		play_anim(1)
	else:
		velocity = Vector2.ZERO
		play_anim(0)
		tempo_espera -= delta
		if tempo_espera <= 0:
			estado = Estado.PERSEGUINDO

func atualizar_direcao(direcao):
	if abs(direcao.x) > abs(direcao.y):
		if direcao.x < 0:
			current_dir = "left"
		else:
			current_dir = "right"
	else:
		if direcao.y < 0:
			current_dir = "up"
		else:
			current_dir = "down"

func investigar(ponto):
	if estado == Estado.DORMINDO:
		return
	estado = Estado.INVESTIGANDO
	ponto_barulho = ponto
	tempo_espera = 3.0

func dormir():
	estado = Estado.DORMINDO
	velocity = Vector2.ZERO
	play_anim(0)
	sprite.modulate = Color(0.6, 0.6, 1.0)
	timer_sono.start()

func _acordar():
	estado = Estado.PERSEGUINDO
	sprite.modulate = Color(1, 1, 1)

func play_anim(movement):
	var dir = current_dir
	var sprite = $AnimatedSprite2D
	
	if dir == "left":
		sprite.flip_h = true
		if movement == 1:
			sprite.play("side_walk")
		else:
			sprite.play("side_idle")
	
	if dir == "right":
		sprite.flip_h = false
		if movement == 1:
			sprite.play("side_walk")
		else:
			sprite.play("side_idle")
	
	if dir == "down":
		sprite.flip_h = false
		if movement == 1:
			sprite.play("front_walk")
		else:
			sprite.play("front_idle")
	
	if dir == "up":
		sprite.flip_h = false
		if movement == 1:
			sprite.play("back_walk")
		else:
			sprite.play("back_idle")

func machucar_jogador():
	pode_machucar = false
	alvo.receber_dano(global_position)
	
	if not is_inside_tree():
		return
	await get_tree().create_timer(1.0).timeout
	pode_machucar = true
