extends Camera2D

#@export var speed := 3000
#var can_move_camera := true
#var direction := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
# this allows the camera to be moved giving the effect of the player speeding up. 
func _process(delta: float) -> void:
	pass
	#if position.x > -59979.0 or position.x < -48944.0:
		
		#direction = 0
	
	#	if Input.is_action_pressed("ui_right"):
			#direction = -1
		#elif Input.is_action_pressed("ui_left"):
			#direction = 1
		
		#position.x += direction * speed * delta

	#if position.x > -2428.0 or position.x < 2372.0 :
		#can_move_camera = true
		#if can_move_camera == true:
			#direction = 0
		
			#if Input.is_action_pressed("ui_right"):
				#direction = -1
			#elif Input.is_action_pressed("ui_left"):
				#direction = 1
		
			#position.x += direction * speed * delta
			#print(position.x)
		
	#elif position.x < -2428.0 or position.x > 2372.0:
		#can_move_camera = false
	
	#if can_move_camera == false:
		#speed = 1
	
