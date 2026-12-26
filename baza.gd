extends Node2D
## signals
signal create_basic_wagon
signal create_mother_wagon
signal create_turret_wagon

signal worker_spawn
signal brawler_spawn
## enums
## consts
#move loading when player push button to buy wagons
const BASIC_WAGON = preload("uid://cuyg6fe7gxry7")
const MOTHER_WAGON = preload("uid://xlytr45db5f0")
const TURRET_WAGON = preload("uid://bqx7804uo3ktr")

const WORKER = preload("uid://dvjvlf5c7kjdh")
const BRAWLER = preload("uid://bgmlc71ghd6vh")
const COMMANDOS = preload("uid://byrtgkusti1uo")
## exports
## public vars
var mother_type: StringName
## private vars
var _last_wag_progress_ratio: float
#var _borders := {}
## onready vars
@onready var worker_sprite: Sprite2D = $MousePhantoms/WorkerSprite
@onready var brawler_sprite: Sprite2D = $MousePhantoms/BrawlerSprite
##### BUILT-IN OVERRIDE METHODS #####
func _ready() -> void:
	Globals.baza = self
	Globals.time = 0.
	Globals.res_dict = {
		"coal": 3,
		"catnip": 3
	}
	Globals.cur_res_type = "coal"
	Globals.spawn_borders = {
		"up": $Borders.get_node("up").global_position.y,
		"down": $Borders.get_node("down").global_position.y,
		"left": $Borders.get_node("left").global_position.x,
		"right": $Borders.get_node("right").global_position.x
	}
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	#Wagons signals connections
	connect("create_basic_wagon", (Callable(self, "_on_create_basic_wagon")))
	connect("create_mother_wagon", (Callable(self, "_on_create_mother_wagon")))
	connect("create_turret_wagon", (Callable(self, "_on_create_turret_wagon")))
	#Units signals connections
	connect("worker_spawn", (Callable(self, "_on_worker_spawn")))
	connect("brawler_spawn", (Callable(self, "_on_brawler_spawn")))


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("LMB") and worker_sprite.visible == true:
		worker_sprite.visible = false
		var worker = WORKER.instantiate()
		Globals.baza.add_child(worker)
		worker.global_position = get_global_mouse_position()
	if event.is_action_pressed("LMB") and brawler_sprite.visible == true:
		brawler_sprite.visible = false
		var brawler = BRAWLER.instantiate()
		Globals.baza.add_child(brawler)
		brawler.global_position = get_global_mouse_position()


func _unhandled_input(_event: InputEvent) -> void:
	if (Input.is_action_just_released(&"Enter") || 
	Input.is_action_just_released(&"LMB")):
		get_viewport().set_input_as_handled()
		Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	
	if Input.is_action_just_released(&"Esc"):
		get_viewport().set_input_as_handled()
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CONFINED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE) 
		else:
			get_tree().quit()


func _physics_process(delta: float) -> void:
	Globals.time += delta
	worker_sprite.global_position = get_global_mouse_position()
	brawler_sprite.global_position = get_global_mouse_position()
	
	if $RollingStock.get_child_count() > 0: # To right placed wagon spawn 
		_last_wag_progress_ratio = $RollingStock.get_child(-1).progress_ratio


##### PUBLIC METHODS #####
##### PRIVATE METHODS #####
func _on_unit_is_freed() -> void:
	for mother_wag in $RollingStock.get_children():
		if mother_wag.has_meta("WagonType") and mother_wag.get_meta("WagonType") == "мать":
			mother_wag.max_workers -= 1


func _on_create_basic_wagon() -> void:
	var wag = BASIC_WAGON.instantiate()
	wag.launch($RollingStock, _last_wag_progress_ratio)
	$RollingStock/WagonHead.hp += wag.hp
	wag.order_in_stock = $RollingStock.get_child_count()
func _on_create_mother_wagon() -> void:
	var wag = MOTHER_WAGON.instantiate()
	wag.launch($RollingStock, _last_wag_progress_ratio)
	$RollingStock/WagonHead.hp += wag.hp
	wag.order_in_stock = $RollingStock.get_child_count()
	match mother_type:
		"workers":
			wag.type = 0
		"brawlers":
			wag.type = 1
func _on_create_turret_wagon() -> void:
	var wag = TURRET_WAGON.instantiate()
	wag.launch($RollingStock, _last_wag_progress_ratio)
	$RollingStock/WagonHead.hp += wag.hp
	wag.order_in_stock = $RollingStock.get_child_count()


func _on_worker_spawn() -> void:
	if Globals.workers_count > 0: Globals.workers_count -= 1
	worker_sprite.visible = true
func _on_brawler_spawn() -> void:
	if Globals.brawlers_count > 0: Globals.brawlers_count -= 1
	brawler_sprite.visible = true
