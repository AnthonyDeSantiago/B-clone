extends Label

var timer = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str($"../RoundTimer".time_left)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer > 1:
		text = str(int($"../RoundTimer".time_left))
		timer = 0
	else:
		timer += delta
	pass
