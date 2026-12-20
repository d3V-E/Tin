extends Node2D

@export var d: PackedScene
@export var g: PackedScene
var time = 0


func _ready():
	$CanvasLayer/RichTextLabel.text = ""

func spawn():
	var loc = $Marker2D.global_position
	
	var de = d.instantiate()
	de.global_position = loc + Vector2(0 , -40)
	add_child(de)
	
	var ge = g.instantiate()
	ge.global_position = loc
	add_child(ge)



func _on_timer_timeout():
	spawn()
	time += 1
	$CanvasLayer/RichTextLabel.text = str(time)
