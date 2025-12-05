extends Node2D

var words_list : Array[Dictionary] = [
	{ "ru": "слово", "en": "word" },
	{ "ru": "письмо", "en": "letter" },
	{ "ru": "нос", "en": "nose" }	
]

var index : int = 0


@onready var back_btn = $VBoxContainer/Header/BackButton
@onready var next_btn = $VBoxContainer/Header/NextButton
@onready var content = $VBoxContainer/Content

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	SceneManager.push_scene("res://main.tscn")
	
	back_btn.text = "Back"
	next_btn.text = "Next"
		
	next_btn.pressed.connect(_on_next_button_pressed)
	back_btn.pressed.connect(_on_back_button_pressed)
	
	content.set_word(words_list[index]["en"])
	content.set_word_buttons(words_list[index]["en"])
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_next_button_pressed() -> void:
	index += 1 
	index = calculate_words_index(index)
		
	var current_word : Dictionary = words_list[index]
		
	content.set_word(current_word["en"])
	content.randomize_letters(current_word["en"])
	content.set_word_buttons(words_list[index]["en"])

func _on_back_button_pressed() -> void:
	index -= 1 
	index = calculate_words_index(index)
		
	var current_word : Dictionary = words_list[index]
		
	content.set_word(current_word["en"])
	content.randomize_letters(current_word["en"])
	content.set_word_buttons(words_list[index]["en"])
	
func calculate_words_index(index: int) -> int:
	if index >= words_list.size():
		index = 0
	elif index < 0:
		index = words_list.size()-1
	return index
