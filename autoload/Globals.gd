extends Node
## signals
## enums
## consts
## exports
## public vars
var baza: Node2D
var time: float
var spawn_borders = {}
var cur_res_type: StringName = "coal"
var res_dict := {
	"coal": 3.,
	"catnip": 3.
}

var workers_count := 6
var brawlers_count := 6
var workers_cap := 6
var brawlers_cap := 6
var workers_spawn_cd := 10.
var workers_spawn_freq := 10.
var brawlers_spawn_cd := 10.
var brawlers_spawn_freq := 10.

var train_move := 1

var wagon_units_prices := {
	"basic": {"coal": 1, "catnip": 0},
	"spawner": {"coal": 1, "catnip": 3},
	"turret": {"coal": 3, "catnip": 2},
}

var res_spawn_counts := {}
## private vars
## onready vars
# "obj_" for node references;
##### BUILT-IN OVERRIDE METHODS #####
func _process(delta: float) -> void:
	if workers_spawn_cd <= 0. and workers_count < workers_cap:
		workers_spawn_cd = workers_spawn_freq
		workers_count += 1
	if brawlers_spawn_cd <= 0. and brawlers_count < brawlers_cap:
		brawlers_spawn_cd = brawlers_spawn_freq
		brawlers_count += 1
	workers_spawn_cd -= delta
	brawlers_spawn_cd -= delta
##### PUBLIC METHODS #####
##### PRIVATE METHODS #####
