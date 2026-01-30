extends Area2D

@export var velocidade: float = 500.0 # Velocidade inicial (pixels por segundo)
@export var aceleracao: float = 200.0 # O quanto ele acelera por segundo

func _process(delta: float) -> void:
	# 1. Aumentamos a velocidade ao longo do tempo (Aceleração)
	velocidade += aceleracao * delta
	
	# 2. Movemos o laser usando a velocidade atualizada e o delta
	# Usamos -= porque no Godot o Y diminui para subir
	position.y -= velocidade * delta

# Não esqueça de limpar o laser quando ele sair da tela!
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
