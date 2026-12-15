extends Control

@onready var txt_nome: LineEdit = $VBoxContainer/txt_nome


func _pegar_nome() -> void:
	var nome := txt_nome.text.strip_edges()
	Networkhandler.nome_local = nome if not nome.is_empty() else "Jogador"


func _on_start_pressed() -> void:
	_pegar_nome()
	if Networkhandler.start_server() == OK:
		get_tree().change_scene_to_file("res://main.tscn")


func _on_btn_enter_pressed() -> void:
	_pegar_nome()
	if Networkhandler.start_client() == OK:
		get_tree().change_scene_to_file("res://main.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
