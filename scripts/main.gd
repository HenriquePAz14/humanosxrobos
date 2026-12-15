extends Node2D

@onready var multiplayer_spawner: MultiplayerSpawner = $MultiplayerSpawner

# Called when the node enters the scene tree for the first time.
func _ready():
	if multiplayer.is_server():
		multiplayer_spawner.spawn_player(multiplayer.get_unique_id())
	seed(Time.get_unix_time_from_system())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
