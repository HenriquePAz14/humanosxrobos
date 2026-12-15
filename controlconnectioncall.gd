extends Control

@export var label: Label
@onready var botoes: HBoxContainer = $HBoxContainer

var remetente
var destinatario

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str((remetente), " está ligando para solicitar uma conexão (isso pode expor seus dados)")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func set_players(player, connplayer):
	print(player, connplayer)
	remetente = player
	print(remetente)
	destinatario = connplayer


func _on_btn_atender_pressed() -> void:
	label.text = str("Atendido")
	botoes.visible = false
	


func _on_btn_recusar_pressed() -> void:
	label.text = str("Recusado")
	botoes.visible = false
