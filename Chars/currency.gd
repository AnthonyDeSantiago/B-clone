extends CharacterBody2D
class_name Currency

const SPEED = 1000
var player: Player
# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player:
		if position.distance_to(player.global_position) < 100:
			player.inc_money(5)
			queue_free()
		velocity = (player.global_position - position).normalized() * SPEED
	move_and_slide()


func _on_player_entered(body: Node2D) -> void:
	if body is Player:
		player = body
	pass # Replace with function body.
