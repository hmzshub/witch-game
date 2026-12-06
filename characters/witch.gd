extends CharacterBody2D

const SPEED := 100.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	anim.play("idle")
	
func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = dir * SPEED
	move_and_slide()
	
	if dir == Vector2.ZERO:
		anim.play("idle")
	else:
		anim.play("walk")
		if dir.x != 0:
			anim.flip_h = dir.x < 0
	
	
	
	
	
