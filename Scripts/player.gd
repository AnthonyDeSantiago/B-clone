extends CharacterBody2D
class_name Player


const SPEED = 800.0
const JUMP_VELOCITY = -400.0
var health = 100
var money = 0

@onready var health_bar:TextureProgressBar = $HUD/Stats/HealthBar
@onready var money_ui: Label = $HUD/Stats/Money

func _ready() -> void:
	money_ui.text = str(money)

func _physics_process(delta: float) -> void:
	health_bar.value = health
	if health <= 0:
		die()
	var direction := Input.get_axis("left", "right")
	var vertical := Input.get_axis("up", "down")
	
	if vertical:
		velocity.y = vertical * SPEED
	else:
		#velocity.y = move_toward(velocity.y, 0, SPEED)
		velocity.y = 0
		
	if direction:
		velocity.x = direction * SPEED
	else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.x = 0

	move_and_slide()
	
func inc_money(inc: float):
	money += inc
	money_ui.text = str(money)

func die():
	get_parent().get_tree().paused = true
	$HUD/GameOverGroup.visible = true

func _on_retry_button_pressed() -> void:
	print("retry pressed")
	get_parent().get_tree().paused = false
	get_parent().get_tree().reload_current_scene()
