extends BasePlayer
class_name Robo

var vivo = true as bool
const SUCATAPNG = preload("uid://bhkp7j7w3gh6u")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#
func morrer(spr_player):
	if vivo:
		vivo = false
		spr_player.texture = SUCATAPNG
		spr_player.scale = Vector2(0.18,0.18)

#@rpc("any_peer", "call_local")
#func morrer():
#	if vivo:
#		vivo = false
#		sprite_2d.texture = load("res://assets/sucatapng.png")
#		sprite_2d.scale = Vector2(0.18,0.18)
