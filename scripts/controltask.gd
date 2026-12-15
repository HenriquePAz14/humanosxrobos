extends Control



var player
var player_to_connect
var obj_task
var task_scene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	task_scene = get_tree().current_scene

	var label: Label = $VBoxContainer/PanelContainer/Label
	label.text = str(player_to_connect)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_player(p):
	player = p
func set_conplayer(obj):
	player_to_connect = obj.player_to_connect
	

func _on_solicitar_pressed() -> void:
	player_to_connect.ligacao.rpc_id(player_to_connect.get_multiplayer_authority(),player)

func _on_cancelar_pressed() -> void:
	super.queue_free()
