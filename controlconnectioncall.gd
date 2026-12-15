extends Control

@export var label: Label


var remetente
var destinatario

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str((remetente), " está ligando para solicitar uma conexão")

func set_players(player, connplayer):
	print(player, connplayer)
	remetente = player
	print(remetente)
	destinatario = connplayer
