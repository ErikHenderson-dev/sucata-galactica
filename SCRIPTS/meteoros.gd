extends Node2D

@export var pre_inimigo: PackedScene
var tempo = 0.0
var tempo_limite = 2.0
# DICA: Em vez de fixar 1152, pegue o tamanho real da janela automaticamente
@onready var largura_tela = get_viewport_rect().size.x

func _process(delta: float) -> void:
	tempo += delta
	if tempo > tempo_limite:
		criar_inimigo()
		tempo = 0.0
		# Randomiza o tempo para o próximo spawn
		tempo_limite = randf_range(0.8, 2.5) 
		
func criar_inimigo():
	if pre_inimigo == null:
		push_warning("Cuidado: Você esqueceu de arrastar o Meteoro para o Spawner!")
		return

	var meteoro = pre_inimigo.instantiate()
	
	# 1. Cálculo de posição aleatória
	var x_random = randf_range(50, largura_tela - 50) # Margem de 50px para não nascer cortado
	meteoro.global_position = Vector2(x_random, -50) 

	# 2. Correção da variável de velocidade
	# Verificamos se a variável existe no script do meteoro
	if "velocidade" in meteoro:
		# Lembre-se: se o meteoro usa DELTA, use valores altos (200-400)
		# Se não usa delta, use valores baixos (2-5)
		meteoro.velocidade = randf_range(150, 400)

	# 3. Adicionar à árvore principal
	# É melhor adicionar à cena principal para que, se o spawner se mover,
	# os meteoros que já nasceram não se movam junto.
	get_tree().current_scene.add_child(meteoro)
