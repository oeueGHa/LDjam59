extends Node2D
## signals
signal spawn_requested(enemy_type: String)
## consts
const ENEMY_DICT := {
	"shahid": preload("uid://de1yhhph76fv7")
}
## exports
@export var spawn_delay := 1.0  # Make cooldown configurable
## public vars
## private vars
var _spawn_timer := 0.0

##### BUILT-IN OVERRIDE METHODS #####
func _ready() -> void:
	spawn_requested.connect(_on_spawn_requested)

func _physics_process(delta: float) -> void:
	# Update cooldown timer
	if _spawn_timer > 0:
		_spawn_timer -= delta
	
	# Only request spawn when timer is ready
	for enemy_type in ENEMY_DICT:
		if _spawn_timer <= 0 and get_parent().request_spawn(enemy_type):
			_spawn_timer = spawn_delay
			spawn_requested.emit(enemy_type)

##### PUBLIC METHODS #####
func enemy_spawn(enemy_type: String) -> void:
	var enemy = ENEMY_DICT[enemy_type].instantiate()
	Globals.baza.call_deferred("add_child", enemy)
	enemy.global_position = global_position + Vector2(randf_range(5.0, 10.0), randf_range(5.0, 10.0))

##### PRIVATE METHODS #####
func _on_spawn_requested(enemy_type: String) -> void:
	enemy_spawn(enemy_type)
