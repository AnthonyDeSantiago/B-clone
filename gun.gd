extends Node2D

var gun_range: float = 500
@onready var collider:CollisionShape2D = $Area2D/CollisionShape2D
@onready var area_thing:Area2D = $Area2D
@onready var fire_timer: Timer = $fire_timer
var closest_enemy: Enemy
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collider.shape.radius = gun_range
	pass # Replace with function body.

func _process(delta: float) -> void:
	closest_enemy = null
	var closest_distance: float
	var overlapping_areas = area_thing.get_overlapping_areas()
	for area_inst in overlapping_areas:
		if area_inst.get_parent() is Enemy:
			var enemy:Enemy = area_inst.get_parent()
			var distance = position.distance_to(enemy.global_position)
			if not closest_enemy or distance < closest_distance:
				closest_enemy = enemy
				closest_distance = distance
			
	if closest_enemy:
		look_at(closest_enemy.global_position)
	pass

func fire() -> void:
	var projectile_scene:PackedScene = get_meta("projectile_array")[0]
	var projectile:Projectile = projectile_scene.instantiate()
	get_parent().get_parent().add_child(projectile)
	projectile.position = $Marker2D.global_position
	projectile.velocity = ($Marker2D.global_position - global_position).normalized()
	


func _on_fire_timer_timeout() -> void:
	if closest_enemy:
		fire()
	fire_timer.start()
