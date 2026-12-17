extends Node2D
const speed=200
func _ready():
	$top.body_entered.connect(_on_body_entered)
	$bottom.body_entered.connect(_on_body_entered)
func _process(delta):
	position.x -= speed*delta
func _on_body_entered(body):
	print("HIT: ", body.name)
	if body.name == "santa":
		get_node("../").death()
