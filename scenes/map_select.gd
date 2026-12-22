extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_skylines_pressed() -> void:
	Global.game_paused = false
	
	
	Global.next_scene = "player_select"
	Global.transition_scene = true
	
	if Global.transition_scene and Global.next_scene == "player_select":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/player_select.tscn")
