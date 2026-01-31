extends CharacterBody2D

@export var velocidade: float = 400.0
@export var laser: PackedScene

var vida_max: int = 10
var vida: int = vida_max

@onready var barra_de_vida = $HUD/ProgressBar

func _ready() -> void:
	# Tentativa segura de achar a barra de vida
	var hud = get_tree().get_first_node_in_group("HUD")
	if hud:
		if hud is ProgressBar:
			barra_de_vida = hud
		else:
			# Procura um nó chamado ProgressBar dentro do que estiver no grupo HUD
			barra_de_vida = hud.find_child("ProgressBar", true, false)
	
	if barra_de_vida:
		barra_de_vida.max_value = vida_max
		barra_de_vida.value = vida
	else:
		print("AVISO: Barra de vida não encontrada, mas o jogo continuará!")

func _physics_process(_delta: float) -> void:
	# Movimento independente de qualquer outra lógica
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * velocidade
	move_and_slide()
	
	if Input.is_action_just_pressed("ui_accept"):
		atirar()

func atirar():
	if laser:
		var tiro = laser.instantiate()
		tiro.global_position = global_position + Vector2(0, -20)
		get_tree().current_scene.add_child(tiro)

func take_damage(amount: int):
	vida -= amount
	#print("Vida: ", vida)
	
	# Atualiza a barra APENAS se ela existir
	if barra_de_vida != null:
		barra_de_vida.value = vida
	
	if vida <= 0:
		get_tree().change_scene_to_file("res://CENAS/game_over.tscn")
