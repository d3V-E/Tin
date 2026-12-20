extends CharacterBody2D

@export var speed = 180.0
@export var drop_speed = 350.0
@export var drop_distance = 100.0

var player: Node2D = null

func _ready():
	player = get_parent().get_node("player")

func _physics_process(delta: float):
	if player == null:
		velocity = Vector2.ZERO
		return
	
	var dx = player.global_position.x - global_position.x
	var dy = player.global_position.y - global_position.y
	
	velocity.x = sign(dx) * speed
	
	if abs(dx) <= drop_distance:
		if abs(dy) > 5:
			velocity.y = sign(dy) * drop_speed
		else:
			velocity.y = 0
	else:
		velocity.y = 0
	
	if has_node("Placeholder") and dx != 0:
		$Placeholder.flip_h = (dx < 0)
	
	move_and_slide()




func _on_area_2d_body_entered(body: Node2D):
	if body.name == "player":
		get_tree().reload_current_scene()
