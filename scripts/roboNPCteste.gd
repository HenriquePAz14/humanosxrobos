extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D



var vivo = true as bool

@rpc("any_peer", "call_local")
func morrer():
	if vivo:
		vivo = false
		sprite_2d.texture = load("res://assets/sucatapng.png")
		sprite_2d.scale = Vector2(0.18,0.18)

func _ready():
	$Sprite2D.material = $Sprite2D.material.duplicate()
