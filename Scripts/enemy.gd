extends CharacterBody2D
class_name Enemy


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var target: Vector2
@onready var currency_scene = preload("res://Chars/currency.tscn")
var health: float = 100
var damage = 10
var player: Player

func _ready() -> void:
	player = get_parent().find_child("player")

func _physics_process(delta: float) -> void:
	$Icon.modulate.v = health
	if health <= 0:
		die()
	target = player.position
	
	if target:
		var direction: Vector2 = (target - global_position).normalized()
		velocity = direction * SPEED
		move_and_slide()

func _on_player_detect_area_entered(body: Node2D) -> void:
	if body is Player:
		queue_free()
		body.health -= damage


func die():
	var currency = currency_scene.instantiate()
	get_parent().add_child(currency)
	currency.position = position
	
	queue_free()
	
