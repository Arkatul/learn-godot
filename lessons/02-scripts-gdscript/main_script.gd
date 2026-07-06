extends Node2D

var speed = 500
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("I'm Ready, baby!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x+=delta*speed
	if position.x+$Sprite2D.get_rect().size.x >= get_viewport_rect().size.x:
		speed = -speed
	if position.x <= 0:
		speed = -speed
