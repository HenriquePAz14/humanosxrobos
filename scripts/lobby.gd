extends Control
## Tela do lobby: lista quem está conectado e, pro host, o botão de começar.
## Ela só mostra o estado que o Networkhandler mantém — quem decide as
## regras (quem entra, quem é espectador, quando começa) é ele.

@onready var painel: PanelContainer = $Painel
@onready var lbl_lista: Label = $Painel/VBox/lbl_lista
@onready var lbl_status: Label = $Painel/VBox/lbl_status
@onready var btn_comecar: Button = $Painel/VBox/btn_comecar
@onready var btn_encerrar: Button = $btn_encerrar


func _ready() -> void:
	btn_comecar.pressed.connect(Networkhandler.comecar_partida)
	btn_encerrar.pressed.connect(Networkhandler.voltar_ao_lobby)
	Networkhandler.lista_atualizada.connect(_atualizar)
	_atualizar()


func _atualizar() -> void:
	var em_lobby := Networkhandler.estado == Networkhandler.Estado.LOBBY
	var espectador := Networkhandler.sou_espectador()

	# O painel aparece no lobby e pra quem está espectando uma partida.
	painel.visible = em_lobby or espectador
	# Botão de encerrar é só do host, e só durante a partida (placeholder
	# até existir vitória de verdade chamando voltar_ao_lobby).
	btn_encerrar.visible = not em_lobby and multiplayer.is_server()

	btn_comecar.visible = em_lobby and multiplayer.is_server()
	btn_comecar.disabled = Networkhandler.jogadores.is_empty()

	if espectador and not em_lobby:
		lbl_status.text = "Partida em andamento — você entra na próxima."
	elif multiplayer.is_server():
		lbl_status.text = "Você é o host. Comece quando todo mundo entrar."
	elif Networkhandler.jogadores.is_empty():
		lbl_status.text = "Conectando..."
	else:
		lbl_status.text = "Aguardando o host começar..."

	var linhas: Array[String] = []
	for id in Networkhandler.jogadores:
		var jogador: Dictionary = Networkhandler.jogadores[id]
		var linha: String = "• " + str(jogador["nome"])
		if id == 1:
			linha += " (host)"
		if id == multiplayer.get_unique_id():
			linha += " (você)"
		if jogador["espectador"]:
			linha += " (espectador)"
		linhas.append(linha)
	lbl_lista.text = "\n".join(linhas) if not linhas.is_empty() else "(ninguém ainda)"
