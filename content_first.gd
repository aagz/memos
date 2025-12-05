#extends Control
extends Game

@onready var translate_word_label : Label = $Content_Row_1/TranslateWordLabel
@onready var btn_row_1 : HBoxContainer = $Content_Row_2/Buttons_Row1
@onready var btn_row_2 : HBoxContainer = $Content_Row_2/Buttons_Row2
#@onready var 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_word(word: String) -> void:
	translate_word_label.text = word

func set_word_buttons(word: String) -> void:
	clear_word_buttons()
	var chars = randomize_letters(word)
	for i in chars:
		var btn = Button.new()
		btn.text = i
		btn_row_1.add_child(btn)
		
func clear_word_buttons() -> void:
	for n in btn_row_1.get_children():
		btn_row_1.remove_child(n)
		n.queue_free()
	

func randomize_letters(word: String) -> Array:
	var chars = Array(word.split(""))
	chars.shuffle()
		
		
	return chars
	
	
