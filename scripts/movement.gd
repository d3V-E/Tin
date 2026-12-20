extends CharacterBody2D


var speed = 300.0
var jump = -400.0
var sword = false

func _physics_process(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("W") and is_on_floor():
		velocity.y = jump
		var t = create_tween()
		t.tween_property($Placeholder , "scale" , Vector2(0.75 , 1.25), 0.1)
		t.tween_property($Placeholder , "scale" , Vector2.ONE , 0.15)
	
	var direction := Input.get_axis("A", "D")
	if sword == false:
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
	elif sword == true:
		if direction:
			velocity.x = direction * (speed - 100)
		else:
			velocity.x = move_toward(velocity.x, 0, (speed - 100))

	move_and_slide()
