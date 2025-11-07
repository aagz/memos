extends Node2D


## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
var main_ref = null

var subject_dict = {}

func setup(subjects, main):
	subject_dict = subjects
	main_ref = main
	create_buttons()
	
func create_buttons():
	var container = $VBoxContainer
	#container.clear()
	
	for subject_name in subject_dict.keys():
		var btn = Button.new()
		btn.text = subject_name
		
		btn.pressed.connect(Callable(self, "_on_subject_pressed").bind(subject_name))
		container.add_child(btn)
		print("loaded")
		
func _on_subject_pressed(subject_name):
	print("Выбран предмет: ", subject_name)
	#var main = get_tree().root.get_node("Main")
	main_ref.load_subject_screen(subject_name)
