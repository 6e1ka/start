extends Node

@export var player_scene: PackedScene

@onready var time_label: Label = $CanvasLayer/TimerUi/TimeLabel
@onready var _game_over_menu: CenterContainer = $CanvasLayer/GameOverMenu
@onready var _enemy_spawner: Node2D = $EnemySpawner
@onready var _health_potion_spawner: Node2D = $HealthPotionSpawner
@onready var _player_multiplayer_spawner: MultiplayerSpawner = $PlayerMultiplayerSpawner
@onready var _player_start_positions: Node2D = $PlayerStartPositions

var _player_spawn_index: int = 0

var time:float = 0.0:
	set(value):
		time = value
		time_label.text = str(floor(time))


func _ready():
	_player_multiplayer_spawner.spawn_function = spawn_player
	if multiplayer.is_server():
		multiplayer.peer_connected.connect(add_player)
		add_player(1)


func _process(delta: float) -> void:
	time += delta


func _on_player_died() -> void:
	_game_over_menu.show()
	_enemy_spawner.stop_timer()
	_health_potion_spawner.stop_timer()
	set_process(false)
	HighscoreManager.set_new_higscore(time)


func add_player(id: int):
	_player_multiplayer_spawner.spawn(id)


func spawn_player(id: int):
	var player: Player = player_scene.instantiate()
	player.multiplayer_id = id
	player.died.connect(_on_player_died)
	var spawn_marker: Marker2D = _player_start_positions.get_child(_player_spawn_index)
	player.position = spawn_marker.position
	_player_spawn_index = (_player_spawn_index + 1) % _player_start_positions.get_child_count()
	return player
