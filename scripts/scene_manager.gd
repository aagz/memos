extends Node
class_name SceneManager

var scene_stack: Array = []

func push_scene(scene_path: String):
	if get_tree().current_scene:
		scene_stack.append(get_tree().current_scene)
	get_tree().change_scene(scene_path)
	
func pop_scene():
	if scene_stack.size() > 0:
		var previous_scene = scene_stack.pop_back()
		get_tree().root.add_child(previous_scene)
		get_tree().current_scene = previous_scene
