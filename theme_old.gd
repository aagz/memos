@tool
extends ProgrammaticTheme

const UPDATE_ON_SAVE = true


#var background_color = Color("#faa")
var font_color = Color.RED

func setup():
	set_save_path("res://themes/light_theme.tres")
	
func define_theme():
	
	var button_color = Color.YELLOW
	var button_hover_color = button_color.darkened(0.05)
	var button_pressed_color = button_color.darkened(0.1)
	var button_border_color = Color("#faa")
	var default_border_width = 10

	var button_style = stylebox_flat({
		bg_color = button_color,

		border_color = button_border_color,
		border_width_left = default_border_width,
		border_width_top = default_border_width,
		border_width_right = default_border_width,
		border_width_bottom = default_border_width,
		
		button_corner_radius = 10
	})
	define_style("Button", {
		normal = button_style,
		corner_radius_bottom_right = 20,
		font_color = Color.BLACK,
	})
	
	define_style("Node2D", {
		font_color = Color.WHITE,
	})
	
	define_variant_style("CheckBox", "Button", {
		normal = button_style,
		hover = button_style,
		active = button_style,
		font_color = Color.RED,
	})
	
