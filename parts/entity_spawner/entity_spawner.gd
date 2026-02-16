extends Node2D


@onready var _positions: Node2D = $Positions
@onready var _spawn_timer: Timer = $SpawnTimer
@onready var _multiplayer_spawner: MultiplayerSpawner = $MultiplayerSpawner

@export var entity_scene: PackedScene
@export var start_interval: float = 1.5
@export var end_interval: float = 0.5
@export var time_delta: float = -0.01
var current_spawn_interval: float = start_interval


func spawn_entity():
	var random_position: Marker2D = _positions.get_children().pick_random()
	var new_entity: Node2D = entity_scene.instantiate()
	new_entity.position = random_position.position
	add_child(new_entity, true)
	if current_spawn_interval >= end_interval:
		pass
	else:
		current_spawn_interval += time_delta
	start_timer()


func _on_spawn_timer_timeout() -> void:
	spawn_entity()


func start_timer():
	_spawn_timer.start(current_spawn_interval)
	
	
func stop_timer():
	_spawn_timer.stop()


func _ready():
	_multiplayer_spawner.add_spawnable_scene(entity_scene.resource_path)
	if multiplayer.is_server():
		start_timer()
