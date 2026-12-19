extends CharacterBody2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurt_timer: Timer = $HurtTimer
@onready var hit_sfx: AudioStreamPlayer2D = $HitSFX

const LAUNCH_POWER = -800
var can_launch = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("platform"):
		queue_free()
		return
	if can_launch and body.is_in_group("player"):
		get_tree().call_group("score", "flash_gold")
		animated_sprite.play("hurt")
		hurt_timer.start()
		hit_sfx.play()
		can_launch = false
		body.velocity.y = LAUNCH_POWER


func _on_hurt_timer_timeout() -> void:
	animated_sprite.play("idle")
	can_launch = true
