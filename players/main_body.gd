extends CharacterBody2D

const SPEED = 300.0

@export var pistol_scene: PackedScene
@export var weapon_offset := Vector2(45, 10)

var weapon: GameEnums.WeaponType = GameEnums.WeaponType.PISTOL
var weapon_instance: Node2D

func _ready() -> void:
	if weapon == GameEnums.WeaponType.PISTOL:
		pistol_scene = preload("res://weapons/pistol_weapon.tscn")
		weapon_instance = pistol_scene.instantiate()
		add_child(weapon_instance)
		weapon_instance.position = weapon_offset

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("game_shoot"):
		if weapon_instance:
			weapon_instance.shoot()

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()
	
