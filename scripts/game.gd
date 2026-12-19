extends Node2D

@onready var player: CharacterBody2D = %Player
@onready var camera: Camera2D = $Player/Camera2D
@onready var platforms: Node = $Platforms
@onready var chickens: Node = $Chickens

var platform_scene = preload("res://scenes/platform.tscn")
var chicken_scene = preload("res://scenes/chicken.tscn")

var highest_y: float
var highest_c_y: float

const MIN_GAP = 60
const MAX_GAP = 70

const C_MIN_GAP = 300
const C_MAX_GAP = 500

const MARGIN = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highest_y = INF
	for platform in platforms.get_children():
		if platform.global_position.y < highest_y:
			highest_y = platform.global_position.y
	highest_c_y = INF
	for chicken in chickens.get_children():
		if chicken.global_position.y < highest_c_y:
			highest_c_y = chicken.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Handle Death (dies when player goes below the camera's bottom edge
	var bottom_edge = camera.global_position.y + (get_viewport_rect().size.y / camera.zoom.y / 2)
	if player.global_position.y > bottom_edge:
		get_tree().reload_current_scene()
	var top_edge = camera.global_position.y - (get_viewport_rect().size.y / camera.zoom.y / 2)
	while highest_y > (top_edge - MARGIN):
		highest_y -= randf_range(MIN_GAP, MAX_GAP)
		var pf_spawn = platform_scene.instantiate()
		pf_spawn.global_position.y = highest_y
		pf_spawn.global_position.x = randf_range(-75, 75)
		platforms.add_child(pf_spawn)
	while highest_c_y > (top_edge - MARGIN):
		highest_c_y -= randf_range(C_MIN_GAP, C_MAX_GAP)
		var ch_spawn = chicken_scene.instantiate()
		ch_spawn.global_position.y = highest_c_y
		ch_spawn.global_position.x = randf_range(-75, 75)
		chickens.add_child(ch_spawn)
