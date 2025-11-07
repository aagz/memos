extends Node2D

var subject_name = ""

var subjects = {
	"Английский": [],
	"Математика": []
}

var current_screen: Node = null

func _ready():
	load_screen("res://screens/screen_main.tscn")
	
func load_screen(path: String):
	if current_screen:
		current_screen.queue_free()
		
	var scene_res = load(path)
	current_screen = scene_res.instantiate()
	$ContentLayer.add_child(current_screen)
	
	if current_screen.has_method("setup"):
		current_screen.setup(subjects, self)
	print(scene_res)
		
func load_subject_screen(subject: String):
	load_screen("res://screens/screen_subject.tscn")
	current_screen.setup(subject)
