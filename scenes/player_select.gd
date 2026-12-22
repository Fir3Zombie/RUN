extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_conner_pressed() -> void:
	Global.character = "conner"
	
	
	Global.next_scene = "skyline"
	Global.transition_scene = true
	

	if Global.transition_scene and Global.next_scene == "skyline":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/node_2d.tscn")


func _on_ben_pressed() -> void:
	Global.character = "ben"
	
	Global.next_scene = "skyline"
	Global.transition_scene = true
	
	
	if Global.transition_scene and Global.next_scene == "skyline":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/node_2d.tscn")
