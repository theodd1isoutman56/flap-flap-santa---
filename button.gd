extends Button

func _pressed():
	get_tree().call_group("main", "newgame")
