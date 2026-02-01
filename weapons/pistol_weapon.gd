extends StaticBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite

func shoot() -> void:
	if sprite.is_playing():
		return
	sprite.play("shoot")
