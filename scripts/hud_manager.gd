extends Control

@onready var btn_atacar: Button = $HBoxContainer/MarginContainer2/btn_atacar
@onready var btn_interagir: Button = $HBoxContainer/MarginContainer/btn_interagir
@onready var obj_task: Area2D = $"../../obj_task"

@export var tmr_cooldown: Timer

var player
var na_task

func set_player(p):
	player = p
	



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	na_task = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player != null:
		btn_interagir.disabled = true if !na_task else false
		if player.role.tem_ataque():
			btn_atacar.visible = true
			btn_atacar.text = str(int(player.tmr_cooldown.time_left)) if player.tmr_cooldown.time_left != 0  else "ATACAR(Q)"
			if player.tmr_cooldown.time_left == 0 && player.role.alvo != null:
				btn_atacar.disabled = false
			else :
				btn_atacar.disabled = true
		else:
			btn_atacar.visible = false
			
		



func _on_btn_atacar_pressed() -> void:
	player.role.matar()


func _on_btn_interagir_pressed() -> void:
	obj_task.interact(player)


func _on_obj_task_body_entered(body: Node2D) -> void:
	if player == body:
		na_task = true


func _on_obj_task_body_exited(body: Node2D) -> void:
	if player == body:
			na_task = false
