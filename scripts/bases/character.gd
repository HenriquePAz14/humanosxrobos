extends RefCounted
class_name BasePlayer

var player

@export var is_local_player = true
@export var speed = 200
enum Tipo {
	HUMANO,
	ROBO
}

enum Classe {
	NERD,
	BRUTO,
}

var tipo: Tipo
var classe: Classe

func setar_alvo():
	pass


func setar_robos_perto(body: Node2D) -> void:
	pass
func dessetar_robos_perto(body: Node2D) -> void:
	pass
func resetar_cooldown() -> void:
	pass
func matar() -> void:
	pass
func tem_ataque():
	return false
