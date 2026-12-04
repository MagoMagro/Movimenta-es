extends CharacterBody2D

@export var speed : int = 50

func _physics_process(_delta: float) -> void:
	
	var direction : Vector2 = get_dir()
	
	velocity = speed * direction
	
	print(velocity)
	
	move_and_slide()
	

func get_dir() -> Vector2:
	
	return Input.get_vector("left", "right", "up", "down")
	
	
	#var dir : Vector2 = Vector2.ZERO
	#
	#if Input.is_action_pressed("up"):
	#	dir += Vector2.UP
	#if Input.is_action_pressed("down"):
	#	dir += Vector2.DOWN
	#if Input.is_action_pressed("left"):
	#	dir += Vector2.LEFT
	#if Input.is_action_pressed("right"):
	#	dir += Vector2.RIGHT
	#
	#return dir.normalized()
