extends CharacterBody2D

@onready var camera_2d: Camera2D = $Camera2D
@onready var tmr_cooldown: Timer = $tmr_cooldown
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var speed = 200.0
var target_task
var role

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

	print(
		"ENTER TREE | name:", name,
		" | authority:", get_multiplayer_authority(),
		" | meu ID:", multiplayer.get_unique_id()
	)

func _ready() -> void:
	
	add_to_group("players")
	camera_2d.enabled = is_multiplayer_authority()
	
	if get_multiplayer_authority() == 1:
		definir_role(Humano.new())
	else:
		definir_role(Robo.new())
		

	if is_multiplayer_authority():
		var hud = get_tree().current_scene.get_node("HUD/hud_control")
		hud.set_player(self)
		abrir_selecao()

	
	
	
func definir_role(nova_role):
	role = nova_role
	role.player = self
	if role is Humano:
		collision_layer = 1
	elif role is Robo:
		collision_layer = 8

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority(): return
	
	
	
	$Sprite2D.material = $Sprite2D.material.duplicate()
	
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()
	if direction.x != 0:
		$Sprite2D.flip_h = direction.x < 0

	role.setar_alvo()

func interagir():
	target_task.interact(self)
	
func open_task(task_scene):
	var task = task_scene.instantiate()
	
	task.set_player(self)
	task.set_conplayer(target_task)
	
	var hud = get_tree().current_scene.get_node("HUD/hud_task")
	hud.open(task)
	
func set_target_task(task):
	target_task = task


func espirrar_print():
	print("atchiim")
	

func _input(event: InputEvent) -> void:
	if !is_multiplayer_authority(): return
	if event.is_action_pressed("interagir") && target_task != null:
		interagir()
	elif event.is_action_pressed("espirrar_print"):
		espirrar_print()
	elif event.is_action_pressed("atacar"):
		role.matar()
		
func _on_attack_range_body_entered(body: Node2D) -> void:
	if !is_multiplayer_authority(): return
	role.setar_robos_perto(body)
	


func _on_attack_range_body_exited(body: Node2D) -> void:
	if !is_multiplayer_authority(): return
	role.dessetar_robos_perto(body)



func _on_tmr_cooldown_timeout() -> void:
	if !is_multiplayer_authority(): return
	role.resetar_cooldown()

@rpc("any_peer", "call_local")
func morrer():
	role.morrer(sprite_2d)
	
@rpc("any_peer", "call_local")
func ligacao(player):
	var cenaliga = preload("res://call.tscn").instantiate()
	get_tree().current_scene.get_node("HUD").add_child(cenaliga)
	cenaliga.set_players(player,self)
	
func abrir_selecao():
	var selecao = preload("res://selecao.tscn").instantiate()

	selecao.jogador = self
	if role is Humano:
		selecao.raca = 1
	elif role is Robo:
		selecao.raca = 0

	get_tree().current_scene.get_node("HUD").add_child(selecao)
