extends CharacterBody2D


@export var speed = 150.0

var player: Node2D = null

func _ready():
	player = get_parent().get_node("player")

func _physics_process(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if player != null:
		var dir = sign(player.global_position.x - global_position.x)
		velocity.x = dir * speed
		if has_node("Placeholder") and dir != 0:
			$Placeholder.flip_h = (dir < 0)
	else:
		velocity.x = 0
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D):
	if body.name == "player":
		get_tree().reload_current_scene()
