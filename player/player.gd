extends CharacterBody2D

@onready var sprite = $Sprite2D
@onready var anim = $AnimationPlayer

@export var ACCELERATION = 500
@export var FRICTION = 40
@export var MAX_SPEED = 230

@export var GRAVITY = 90




var state = "idle"

func _process(delta):
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true
		
	if direction:
		velocity.x = clamp(velocity.x + direction * ACCELERATION, -MAX_SPEED, MAX_SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION)
		
	if state == "idle":
		if direction:
			state = "walk"
			
	elif state == "walk":
		if !direction:
			state = "idle"
			
	anim.play(state)
	
	self.move_and_slide()
	
