extends CanvasLayer

var pontuacao = 0

# Usar um caminho único (Unique Name) ou garantir o acesso
@onready var score_label: Label = $ScoreLabel 

func _ready() -> void:
	# Inicializa o texto no começo para garantir que não apareça "Label" na tela
	atualizar_interface()

func aumentar_pontuacao(valor: int):
	pontuacao += valor
	atualizar_interface()
	
	# DICA: Pequeno efeito de escala quando ganha pontos (Feedback visual)
	var tween = create_tween()
	tween.tween_property(score_label, "scale", Vector2(1.2, 1.2), 0.1)
	tween.tween_property(score_label, "scale", Vector2(1.0, 1.0), 0.1)

func atualizar_interface():
	# %06d formata para ter 6 dígitos com zeros à esquerda (ex: 000120)
	score_label.text = "SCORE: %06d" % pontuacao
