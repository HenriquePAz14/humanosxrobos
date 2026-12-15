extends MultiplayerSpawner
## Spawna o corpo de um jogador. Antes ele spawnava sozinho quando alguém
## conectava; agora quem chama é o main.gd, só quando a partida começa e
## só para quem está na lista de participantes (espectador não ganha corpo).

@export var network_player: PackedScene


func spawn_player(id: int, posicao: Vector2 = Vector2(300, 300)) -> void:
	if !multiplayer.is_server():
		return

	var player: Node = network_player.instantiate()
	player.name = str(id)
	player.position = posicao
	player.set_multiplayer_authority(id)

	get_node(spawn_path).call_deferred("add_child", player)
