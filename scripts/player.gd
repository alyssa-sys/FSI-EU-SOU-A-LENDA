extends CharacterBody2D

const speed = 100

var current_dir = "none"
var pode_receber_dano = true
var forca_empurro = 250.0
var knockback: Vector2 = Vector2.ZERO

func _ready():
	$AnimatedSprite2D.play("front_idle")
	

func _physics_process(delta):
	player_movement(delta)
	if Input.is_action_just_pressed("usar_ampola"):
		usar_ampola()
	if Input.is_action_just_pressed("usar_garrafa"):
		jogar_garrafa()
	


func player_movement(delta):
	if Input.is_action_pressed("ui_right"):
		current_dir = "right"
		play_anim(1)
		velocity.x = speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_left"):
		current_dir = "left"
		play_anim(1)
		velocity.x = -speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_down"):
		current_dir = "down"
		play_anim(1)
		velocity.y = speed
		velocity.x = 0
	elif Input.is_action_pressed("ui_up"):
		current_dir = "up"
		play_anim(1)
		velocity.y = -speed
		velocity.x = 0
	else:
		play_anim(0)
		velocity.x = 0
		velocity.y = 0
	
	velocity += knockback
	knockback = knockback.move_toward(Vector2.ZERO, 900.0 * delta)
	move_and_slide()
	
	
func play_anim(movement):
	var dir = current_dir
	var anim = $AnimatedSprite2D
	
	if dir == "left":
		anim.flip_h = false
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			anim.play("side_idle")
		
	if dir == "right":
		anim.flip_h = true
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			anim.play("side_idle")
		
	if dir == "down":
		anim.flip_h = true
		if movement == 1:
			anim.play("front_walk")
		elif movement == 0:
			anim.play("front_idle")
			
	if dir == "up":
		anim.flip_h = true
		if movement == 1:
			anim.play("back_walk")
		elif movement == 0:
			anim.play("back_idle")

func receber_dano(origem):
	if not pode_receber_dano:
		return
		
	pode_receber_dano = false
	knockback = (global_position - origem).normalized() * forca_empurro
	Jogo.levar_dano()
	
	if not is_inside_tree():
		return
		
	await get_tree().create_timer(1.0).timeout
	pode_receber_dano = true

func usar_ampola():
	if Jogo.ampolas <= 0:
		return
	Jogo.ampolas -= 1
	Jogo.mudou.emit()
	
	for inimigo in get_tree().get_nodes_in_group("infectados"):
		if global_position.distance_to(inimigo.global_position) < 80:
			inimigo.dormir()

func jogar_garrafa():
	if Jogo.garrafas <= 0:
		return
	Jogo.garrafas -= 1
	Jogo.mudou.emit()
	
	var destino = global_position + (get_global_mouse_position() -global_position).limit_length(150.0)
	
	for inimigo in get_tree().get_nodes_in_group("infectados"):
		if inimigo.global_position.distance_to(destino) < 250:
			inimigo.investigar(destino)
