@abstract class_name Game
extends Control

func _ready():
	print("READY!")

func run_game():
	push_error("run_game must be realized in child class")
