extends Node
## Autoload que cuida da conexão ENet e do ciclo da partida.
##
## Ciclo: LOBBY -> EM_PARTIDA -> (fim) -> LOBBY -> ...
## - No LOBBY ninguém tem corpo no mapa; conectar só entra na lista.
## - Ao começar, o servidor fecha a lista de participantes e avisa todo
##   mundo; quem conectar durante a partida entra como espectador e só
##   joga na próxima, quando o ciclo voltar ao lobby.
##
## O servidor é a fonte da verdade da lista de jogadores: clientes pedem
## para entrar, o servidor registra e distribui a lista atualizada.

signal lista_atualizada
signal partida_comecou(participantes: Array)
signal voltou_ao_lobby
signal jogador_saiu(id: int)

enum Estado { LOBBY, EM_PARTIDA }

const IP_ADDRESS: String = "localhost"
const PORT: int = 42069

var peer: ENetMultiplayerPeer
var estado: Estado = Estado.LOBBY
var nome_local: String = "Jogador"

## peer_id -> {"nome": String, "espectador": bool}
var jogadores: Dictionary = {}

## IDs de quem está jogando a partida atual (espectadores ficam de fora).
var participantes: Array = []


func _ready() -> void:
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.server_disconnected.connect(_on_server_disconnected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)


func start_server() -> Error:
	peer = ENetMultiplayerPeer.new()
	var erro := peer.create_server(PORT)
	if erro != OK:
		push_error("Não consegui criar o servidor (porta %d ocupada?): %s" % [PORT, erro])
		return erro
	multiplayer.multiplayer_peer = peer
	estado = Estado.LOBBY
	jogadores = {1: {"nome": nome_local, "espectador": false}}
	participantes = []
	lista_atualizada.emit()
	return OK


func start_client() -> Error:
	peer = ENetMultiplayerPeer.new()
	var erro := peer.create_client(IP_ADDRESS, PORT)
	if erro != OK:
		push_error("Não consegui criar o cliente: %s" % erro)
		return erro
	multiplayer.multiplayer_peer = peer
	estado = Estado.LOBBY
	jogadores = {}
	participantes = []
	return OK


## Só o host chama: fecha a lista de participantes e começa a partida.
func comecar_partida() -> void:
	if not multiplayer.is_server() or estado != Estado.LOBBY:
		return
	var lista: Array = []
	for id in jogadores:
		if not jogadores[id]["espectador"]:
			lista.append(id)
	if lista.is_empty():
		return
	_partida_comecou_rpc.rpc(lista)


## Só o host chama: encerra a partida e volta todo mundo pro lobby.
## (Por enquanto é manual, pelo botão do host; depois a vitória chama isto.)
func voltar_ao_lobby() -> void:
	if not multiplayer.is_server() or estado == Estado.LOBBY:
		return
	for id in jogadores:
		jogadores[id]["espectador"] = false
	_voltou_ao_lobby_rpc.rpc(jogadores)


func sou_espectador() -> bool:
	var eu: Dictionary = jogadores.get(multiplayer.get_unique_id(), {})
	return eu.get("espectador", false)


# --- Registro de jogadores -------------------------------------------------

func _on_connected_to_server() -> void:
	# Cliente acabou de conectar: pede pro servidor entrar na lista.
	_registrar_no_servidor.rpc_id(1, nome_local)


@rpc("any_peer", "reliable")
func _registrar_no_servidor(nome: String) -> void:
	if not multiplayer.is_server():
		return
	var id := multiplayer.get_remote_sender_id()
	var nome_final := nome.strip_edges()
	if nome_final.is_empty():
		nome_final = "Jogador %d" % id
	# Quem chega com a partida rolando entra como espectador.
	jogadores[id] = {"nome": nome_final, "espectador": estado == Estado.EM_PARTIDA}
	_sincronizar_lista.rpc(jogadores, estado)


@rpc("authority", "call_local", "reliable")
func _sincronizar_lista(lista: Dictionary, novo_estado: Estado) -> void:
	jogadores = lista
	estado = novo_estado
	lista_atualizada.emit()


func _on_peer_disconnected(id: int) -> void:
	if not multiplayer.is_server():
		return
	if jogadores.erase(id):
		jogador_saiu.emit(id)
		_sincronizar_lista.rpc(jogadores, estado)


func _on_server_disconnected() -> void:
	# O host caiu: limpa tudo e volta pro menu.
	jogadores = {}
	participantes = []
	estado = Estado.LOBBY
	get_tree().change_scene_to_file("res://main_menu.tscn")


# --- Mudanças de estado (servidor avisa, todo mundo executa) ---------------

@rpc("authority", "call_local", "reliable")
func _partida_comecou_rpc(lista_participantes: Array) -> void:
	estado = Estado.EM_PARTIDA
	participantes = lista_participantes
	partida_comecou.emit(participantes)
	lista_atualizada.emit()


@rpc("authority", "call_local", "reliable")
func _voltou_ao_lobby_rpc(lista: Dictionary) -> void:
	estado = Estado.LOBBY
	jogadores = lista
	participantes = []
	voltou_ao_lobby.emit()
	lista_atualizada.emit()
