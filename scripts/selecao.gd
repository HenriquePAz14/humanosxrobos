extends Control

@onready var label: Label = $Panel/Label
@onready var con_robos: HBoxContainer = $con_robos
@onready var con_humanos: HBoxContainer = $con_humanos

var raca
var jogador


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if raca == 0:
		label.text = "Robô"
		con_robos.visible = true
	else:
		label.text = "Humano"
		con_humanos.visible = true
		


func _on_btn_selectbruto_pressed() -> void:
	jogador.definir_role(Bruto.new())
	queue_free()


func _on_btn_selectrobo_pressed() -> void:
	jogador.definir_role(Robo.new())
	queue_free()
