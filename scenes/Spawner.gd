extends Marker2D

@export var obsticles : Array[PackedScene]
@export var num := 1

func _ready() -> void:
	Global.obsticle_deleted.connect(_on_obsticle_deleted)
	for i in range(num):
		_spawn_obsticle()
		await get_tree().create_timer(1).timeout
	
func _on_obsticle_deleted() -> void:
	_spawn_obsticle()

func _spawn_obsticle() -> void:
	var target_obsticle = obsticles.pick_random()
	var obsticle_inst : Obsticle = target_obsticle.instantiate()
	get_tree().current_scene.add_child.call_deferred(obsticle_inst)
	
	obsticle_inst.global_position.x = global_position.x
	obsticle_inst.global_position.y = randi_range(-1000, 1000)
