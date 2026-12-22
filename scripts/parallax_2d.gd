extends Parallax2D

@export var scroll_speed := 3000.0 
@export var map_width := 28421.0

@export var maps: Array[Node2D] = []

var _loop_width := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.game_paused == false:
		if maps.is_empty():
			for child in get_children():
				if child is Node2D:
					maps.append(child)
					if maps.size() == 2:
						break
		_loop_width = map_width * maxf(float(maps.size()), 1.0)
	
		for i in range(maps.size()):
			maps[i].position.x = i * map_width


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.game_paused == false:
		var dx := scroll_speed * delta
		for m in maps:
			if not is_instance_valid(m):
				continue
			m.position.x -= dx
			if m.position.x <= -map_width:
				m.position.x += _loop_width
