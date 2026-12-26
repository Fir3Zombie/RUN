extends Node

var score := 0
var game_paused := true

var current_scene := "menu"
var next_scene = ""
var transition_scene := false
var game_start := false

var character = ""

signal obsticle_deleted

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if game_paused == true:
		Engine.time_scale = 0

	elif game_paused == false:
		Engine.time_scale = 1
		score += 1



func finish_changescenes():
	if next_scene != "":
		current_scene = next_scene
		next_scene = ""
		transition_scene = false
