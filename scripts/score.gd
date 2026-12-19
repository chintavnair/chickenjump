extends Control

@export var player: CharacterBody2D
@onready var label: Label = $Label

var start_y: float
var best_y: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_y = player.global_position.y
	best_y = player.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.global_position.y < best_y:
		best_y = player.global_position.y
	label.text = str(int((start_y - best_y) / 50))
