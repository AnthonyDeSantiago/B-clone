extends CharacterBody2D
class_name Projectile

@export var damage: float = 10
const SPEED: float = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	velocity = velocity.normalized() * SPEED
	move_and_slide()
	pass


func _on_enemy_entered(area: Area2D) -> void:
	if area.get_parent() is Enemy:
		area.get_parent().health -= damage
		queue_free()
	pass # Replace with function body.
