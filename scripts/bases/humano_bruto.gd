extends Humano
class_name Bruto

var cooldown = false

var robos_perto = {}

var alvo = null



func setar_alvo():
	var menor_distancia = INF
	
	for i in robos_perto:
		robos_perto[i] = player.global_position.distance_to(i.global_position)
		if i != alvo:
			i.get_node("Sprite2D").material.set_shader_parameter("enabled",false)

			
		
	for i in robos_perto:
		if robos_perto[i] < menor_distancia:
			menor_distancia = robos_perto[i]
			alvo = i
	
	if !robos_perto.has(alvo):
		alvo = null
	
	if alvo != null:
		alvo.get_node("Sprite2D").material.set_shader_parameter("enabled",true)


func setar_robos_perto(body: Node2D) -> void:
	if body == player || !body.role.vivo:
		return
	else:
		robos_perto[body] = null
		


func dessetar_robos_perto(body: Node2D) -> void:
	var sprite = body.get_node_or_null("Sprite2D")

	if sprite != null and sprite.material != null:
		sprite.material.set_shader_parameter("enabled", false)
		robos_perto.erase(body)


func resetar_cooldown() -> void:
	cooldown = false
	

	
func matar() -> void:
	if alvo != null && !cooldown:
		player.global_position = alvo.global_position
		alvo.morrer.rpc()
		alvo.get_node("Sprite2D").material.set_shader_parameter("enabled",false)
		robos_perto.erase(alvo)
		player.tmr_cooldown.start()
		cooldown = true

func tem_ataque() -> bool:
	return true
