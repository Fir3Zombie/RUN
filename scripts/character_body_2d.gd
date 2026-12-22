extends CharacterBody2D


var SPEED = 1500
var JUMP_VELOCITY = -1500.0

@onready var anim = $conner

@onready var anim1 = $Ben


@onready var timer = $slide_timer
@onready var slide_HB = $slide_hitbox
@onready var run_HB = $run_hitbox
@onready var run_LHB = $run_left_hitbox


var can_move := true
var can_jump := true
var direction := 1
var slide := false
var can_slide := true
var jumps_remaining := 1
var jump_speed := 3000
var max_jumps = 1
var stumble := false





func _ready() -> void:
	slide_HB.disabled = true
	run_HB.disabled = false



func _physics_process(_delta: float) -> void:
	
	
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * 0.05


	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and jumps_remaining > 0:
			jumps_remaining -= 1
			velocity.y = JUMP_VELOCITY
			print("player jumped!")
			print(jumps_remaining)

	
	# this resets the players jumps allowing the player to jump again once on the floor
	if is_on_floor():
		jumps_remaining = max_jumps


	# Handles slide.
	if Input.is_action_just_pressed("ui_down") and is_on_floor() and can_slide:
		slide = true
		can_slide = false
		print("player sliding")
		timer.start()
	
	
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	# Movement as the character will only need to move they the need for a Input is not needed.
	if can_move == true: 
		#velocity.x = direction * SPEED
		velocity.x = 0
	# this allows me to stop the player from moving at any time I need them to.
	if can_move == false:
		velocity.x = 0
	if can_jump == false:
		max_jumps = 0
		


	# This sets up a speed system so that the player can increase or decrease speed
	# later on I plan on changing this into a system that moves the player up or down the camera instead of only changing speed.
	# a way to speed up player speed
	# unsure if this will stay or not
	#if Input.is_action_pressed("ui_right"):
		#if SPEED <= 13000:
			#SPEED = SPEED + 50
			#print(SPEED)
	#if Input.is_action_pressed("ui_left"):
		#if SPEED >= 5000:
			#SPEED = SPEED - 50
			#print(SPEED)
		
	
	
	# allows the player to slide by disableing different hit boxes when slide = true and enabling others.
	# activates slide hitbox
	if slide == true:
		slide_HB.disabled = false
		run_HB.disabled = true
		run_LHB.disabled = true
	#activates hitbox for player if hes running right
	elif slide == false and direction == 1:
		slide_HB.disabled = true
		run_HB.disabled = false
		run_LHB.disabled = true
	
	elif slide == false and direction == -1:
		slide_HB.disabled = true
		run_HB.disabled = true
		run_LHB.disabled = false
		
	#Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction_move := Input.get_axis("ui_left", "ui_right")
	if direction_move:
		velocity.x = direction_move * SPEED
	else:
		velocity.x = move_toward(velocity.x, 1, SPEED)
		

	move_and_slide()
	animation()
	
	
# allows the animations to play at their given movents.
func animation():
	if Global.character == "conner":
		anim1.hide()
		anim.show()
		
		if can_move == true and not slide and is_on_floor() and stumble == false:
			anim.play("movement")
			if direction == 1:
				anim.flip_h = true
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim.flip_h = false
	
		if can_move == false and not slide and is_on_floor() and stumble == false:
			anim.play("idle")
			if direction == 1:
				anim.flip_h = true
		#changes the direction of the sprite if they are running left
			elif direction == -1:
				anim.flip_h = false
	
	# plays slide animation
		if slide == true and is_on_floor() and stumble == false:
			anim.play("slide")
			if direction == 1:
				anim.flip_h = true
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim.flip_h = false
				
	#plays jump animation
		if not is_on_floor() and stumble == false:
			anim.play("jump")
			if direction == 1:
				anim.flip_h = true
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim.flip_h = false
			
		# plays stumble animation
		if stumble == true and can_move:
			anim.play("stumble")
			anim.flip_h = true
			print("stumble")
			
	elif Global.character == "ben":
		anim.hide()
		anim1.show()
		
		if can_move == true and not slide and is_on_floor() and stumble == false:
			anim1.play("movement")
			if direction == 1:
				anim1.flip_h = true
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim1.flip_h = false
	
		if can_move == false and not slide and is_on_floor() and stumble == false:
			anim1.play("idle")
			if direction == 1:
				anim1.flip_h = true
		#changes the direction of the sprite if they are running left
			elif direction == -1:
				anim1.flip_h = false
	
	# plays slide animation
		if slide == true and is_on_floor() and stumble == false:
			anim1.play("slide")
			if direction == 1:
				anim1.flip_h = false
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim1.flip_h = true
				
	#plays jump animation
		if not is_on_floor() and stumble == false:
			anim1.play("jump")
			if direction == 1:
				anim1.flip_h = true
		#changes the direction of the animation if they are running left
			elif direction == -1:
				anim1.flip_h = false
			
		# plays stumble animation
		if stumble == true and can_move:
			anim1.play("stumble")
			anim1.flip_h = true
			print("stumble")
	

	
# gives the player a method allowing me to set up slowing objects more easily.
func player():
	pass

# if the player enters this block they will completly stop moving. This also causes idle animation to play
func _on_stop_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		can_move = false
		can_jump = false
		can_slide = false
		print("all movement ended")
		direction = -1

func _on_stop_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		can_move = true
		print("all movement has commenced")
		
		
func _on_turn_around_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		# this checks if the player is running right and makes them run left when they enter the body
		if direction == 1:
			direction = -1
			print("turning left")
		#this checks if the player is running left amd makes them run right when they enter the body
		elif direction == -1:
			direction = 1
			print("turning right")
	
	
# stops the slide. when the timer runs out the slide ends and movement hitbox and animation begin to play
func _on_slide_timer_timeout() -> void:
	slide = false
	can_slide = true
	print("slide ended")


func _on_obsticles_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		stumble = true
		if Global.score > 100:
			Global.score -= 100

		elif Global.score <= 100:
			Global.score = 0
		print("player entered obsticle area")
	


func _on_obsticles_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		stumble = false
		#speed_increase()

		print("player left obsticle area")
		
# currently not working try to fix by next time
#func speed_increase():
	#while SPEED <= 4000:
		#SPEED += 1
		#print(SPEED)
