extends Node2D

@onready var enemy_spawn_timer: Timer = $enemy_spawn_timer
var rng: RandomNumberGenerator = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	enemy_spawn_timer.start()
	var enemy_scene: PackedScene = get_meta("Enemies_Array").pick_random()
	var enemy:Enemy = enemy_scene.instantiate()
	add_child(enemy)
	var xrand = 2000/2
	var yrand = 2000/2
	enemy.position.x = rng.randi_range(-xrand, xrand)
	enemy.position.y = rng.randi_range(-yrand, yrand)
	pass # Replace with function body.
