extends CharacterBody2D

const VELOCIDADE = 60.0
const DISTANCIA_PERSEGUICAO = 120.0

var alvo = null
var current_dir = "down"
var pode_machucar = true

@onready var sprite = $AnimatedSprite2D

func _ready():
	alvo = get_tree().get_first_node_in_group("player")

func _physics_process(_delta):
	if alvo == null:
		return
	var distancia = global_position.distance_to(alvo.global_position)
	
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
