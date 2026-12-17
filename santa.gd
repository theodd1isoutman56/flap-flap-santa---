extends CharacterBody2D

const grav:int = 1000
const maxwell:int = 600
const flapz:int = -350
var flying:bool = false 
var falling:bool = false
const starting=Vector2(100,  400)
func _ready():
	reset()

func reset():
	falling=false
	flying=false
	position=starting
	velocity=Vector2.ZERO
	set_rotation(0)
func _physics_process(delta):
	if flying or falling:
		velocity.y += grav * delta
		if velocity.y>maxwell:
			velocity.y=maxwell
		if flying:
			set_rotation(deg_to_rad(velocity.y * 0.05))
			$AnimatedSprite2D.play()
		elif falling:
			set_rotation(PI/2)
			$AnimatedSprite2D.stop()
		var collision = move_and_collide(velocity * delta)
		if collision:
			get_tree().call_group("game", "death")
	else:
		$AnimatedSprite2D.stop()	
func flap():
	velocity.y = flapz
