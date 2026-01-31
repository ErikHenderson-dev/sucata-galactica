extends Area2D

var velocidade = 200
var dano = 2

func _process(delta: float) -> void:
	position.y += velocidade * delta

# --- DETECÇÃO DE CORPOS (PLAYER) ---
# Conecte o sinal 'body_entered' a esta função no Editor
func _on_body_entered(body: Node2D) -> void:
	# Usamos 'or' para garantir que funcione mesmo se o grupo ou o nome tiverem erro
	if body.is_in_group("player") or body.name.begins_with("player"):
		#print("Inimigo: Bati no Player!")
		if body.has_method("take_damage"):
			body.take_damage(dano)
		queue_free() # Meteoro some ao atingir o player

# --- DETECÇÃO DE ÁREAS (LASER) ---
# Conecte o sinal 'area_entered' a esta função no Editor
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("laser"):
		#print("Inimigo: Fui atingido pelo Laser!")
		
		# Sistema de Pontuação
		var hud = get_tree().get_first_node_in_group("HUD")
		if hud and hud.has_method("aumentar_pontuacao"):
			hud.aumentar_pontuacao(10)
		
		# Limpeza
		area.queue_free() # Remove o laser
		queue_free()      # Remove o meteoro
