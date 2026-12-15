extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var player_to_connect

# Called when the node enters the scene tree for the first time.
func _ready():
	$Sprite2D.material = $Sprite2D.material.duplicate()
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_body_entered(body: Node2D) -> void:
	body.set_target_task(self)

func interact(p):
	if player_to_connect == null:
		var taskable_players = get_tree().get_nodes_in_group("players").duplicate()
		taskable_players.erase(p)
		player_to_connect = taskable_players.pick_random()
	p.open_task(preload("res://Cenas/Tasks/taskteste.tscn"))
