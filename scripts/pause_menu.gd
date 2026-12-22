extends CanvasLayer

@onready var pause_screen = $Control
@onready var pause_button = $pause
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_screen.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		


func _on_unpause_pressed() -> void:
	Global.game_paused = false
	pause_screen.hide()
	pause_button.show()

func _on_menu_pressed() -> void:
	Global.score = 0
	Global.next_scene = "menu"
	Global.transition_scene = true
	
	if Global.transition_scene and Global.next_scene == "menu":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/menu.tscn")


func _on_pause_pressed() -> void:
	Global.game_paused = true
	pause_screen.show()
	pause_button.hide()
	
