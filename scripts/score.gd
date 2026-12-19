extends Control

@export var player: CharacterBody2D
@onready var label: Label = $Label
@onready var timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var start_y: float
var best_y: float

@export var gold_font: Font
var white_font: Font

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_y = player.global_position.y
	best_y = player.global_position.y
	white_font = label.get_theme_font("font")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.global_position.y < best_y:
		best_y = player.global_position.y
	label.text = str(int((start_y - best_y) / 50))


func flash_gold() -> void:
	label.add_theme_font_override("font", gold_font)
	animation_player.play("pop")
	timer.start()

func _on_timer_timeout() -> void:
	label.add_theme_font_override("font", white_font)
