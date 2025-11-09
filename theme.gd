@tool
extends ProgrammaticTheme

const UPDATE_ON_SAVE = true

var default_font = "res://fonts/BalsamiqSans-Regular.ttf"
var default_font_size = 16

var BACKGROUND_COLOR = Color("#f7f7f7")
var FONT_COLOR = Color("#3c3c3c")
var MAIN_COLOR = Color("#58cc02")
var BORDER_WIDTH = 4
var BORDER_RADIUS = BORDER_WIDTH * 2
var CONTENT_MARGIN = 20

func setup():
	set_save_path("res://themes/light_theme.tres")
	
	
var normal_button_style = stylebox_flat({
	bg_color = BACKGROUND_COLOR,
	
	border_width_left = BORDER_WIDTH,
	border_width_top = BORDER_WIDTH,
	border_width_right = BORDER_WIDTH,
	border_width_bottom = BORDER_WIDTH,
	
	corner_radius_top_left = BORDER_RADIUS,
	corner_radius_top_right = BORDER_RADIUS,
	corner_radius_bottom_left = BORDER_RADIUS,
	corner_radius_bottom_right = BORDER_RADIUS,
	
	content_margin_left = CONTENT_MARGIN,
	content_margin_top = CONTENT_MARGIN,
	content_margin_right = CONTENT_MARGIN,
	content_margin_bottom = CONTENT_MARGIN,
	
	
	border_color = MAIN_COLOR
})


var hover_button_style = stylebox_flat(
	inherit(normal_button_style, {
		bg_color = MAIN_COLOR,
	})
)

func define_theme():
	define_default_font(ResourceLoader.load(default_font))
	define_default_font_size(default_font_size)
	define_style("Button", {
		normal = normal_button_style,
		hover = hover_button_style,
		pressed = inherit(hover_button_style, {
			bg_color = hover_button_style.border_color.darkened(0.05),
			border_color = MAIN_COLOR.darkened(0.05)
		}),
		font_color = FONT_COLOR,
		font_hover_color = FONT_COLOR,
		font_focus_color = FONT_COLOR,
		font_pressed_color = FONT_COLOR
	})
	
	define_variant_style("CheckBox", "Button", {
		#checked = 
		
		normal = normal_button_style,
		pressed = normal_button_style,
		checkbox_checked_color = FONT_COLOR,
		font_color = FONT_COLOR,
		font_hover_color = FONT_COLOR,
		
		font_focus_color = FONT_COLOR,
	})
	
	define_variant_style("CheckButton", "Button", {
		checked = null,
	 	unchecked = null,
		
		normal = normal_button_style,
		pressed = normal_button_style,
		checkbox_checked_color = FONT_COLOR,
		font_color = FONT_COLOR,
		font_hover_color = FONT_COLOR,
		
		font_focus_color = FONT_COLOR,
	})
	
