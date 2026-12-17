
extends Node2D

var gamerunning:bool
var gameover:bool
var scroll
var score
const scrollspd:int = 4
var screensize:Vector2i
var groundheight:int
var pipes: Array
const delay : int=100
const rangep : int =200
const pipe = preload("res://pipe.tscn")
var pipetime:float

func _ready():
	screensize=get_viewport_rect().size
	$ending/Button.pressed.connect(newgame)
	newgame()
	
	
func spawnpipe():
	var pipepipe=pipe.instantiate()
	pipepipe.position=Vector2(screensize.x + 100, randf_range(150, 300))
	add_child(pipepipe)
func _process(delta):
	if gamerunning:
		pipetime += delta
		if pipetime >= 2:
			spawnpipe()
			pipetime=0
			
func death():
	if gameover:
		return
	gameover = true
	gamerunning = false
	$ending.show()
func newgame():
	gamerunning=false
	$ending.hide()
	gameover=false
	pipetime=0
	for p in get_children():
		if p.scene_file_path == "res://pipe.tscn":
			p.queue_free()
	score=0
	scroll=0
	$"SANTA CLAAAYYS/santa".reset()
	
func _input(event):
	if gameover == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if gamerunning == false:
					startgame()
				else:
					if $"SANTA CLAAAYYS/santa".flying:
						$"SANTA CLAAAYYS/santa".flap()

func startgame():
	gamerunning = true
	$"SANTA CLAAAYYS/santa".flying = true
	$"SANTA CLAAAYYS/santa".flap()
