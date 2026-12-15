extends Node2D
## Cena do jogo. Os corpos dos jogadores só nascem quando a partida começa
## (sinal partida_comecou do Networkhandler) e somem ao voltar pro lobby.
## Quem spawna é sempre o servidor; o MultiplayerSpawner replica pros outros.

@onready var multiplayer_spawner: MultiplayerSpawner = $MultiplayerSpawner


func _ready() -> void:
	seed(Time.get_unix_time_from_system())
	Networkhandler.partida_comecou.connect(_on_partida_comecou)
	Networkhandler.voltou_ao_lobby.connect(_on_voltou_ao_lobby)
	Networkhandler.jogador_saiu.connect(_on_jogador_saiu)


func _on_partida_comecou(participantes: Array) -> void:
	if not multiplayer.is_server():
		return
	for i in participantes.size():
		var posicao := Vector2(250.0 + i * 90.0, 320.0)
		multiplayer_spawner.spawn_player(participantes[i], posicao)


func _on_voltou_ao_lobby() -> void:
	if not multiplayer.is_server():
		return
	# Remove os corpos; o spawner avisa os clientes para remover também.
	for corpo in get_tree().get_nodes_in_group("players"):
		corpo.queue_free()


func _on_jogador_saiu(id: int) -> void:
	if not multiplayer.is_server():
		return
	var corpo := get_node_or_null(str(id))
	if corpo != null:
		corpo.queue_free()
