class_name Util
extends Node


static func beginning_ellipsis(text: String, limit) -> String:
	var font: Font
	var text_limit := 0
	var font_size: int
	var character_width: int 
	var text_width: int 

	if limit is Node:
		font = limit.get_theme_font("font")
		text_limit = limit.size.x
		font_size = limit.get_theme_font_size("font_size")
		character_width = font.get_string_size("W", HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		text_width= font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	else:
		#Godot does not expose text overrun on tree, functions on save of file but not
		#when adjusting size of dock
		font = SystemFont.new()
		text_limit = limit
		font_size = 16
		character_width = font.get_string_size("W", HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		text_width = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x

	if (text_limit > text_width):
		return text
	else:
		var difference: int = text_width - text_limit
		var char_count: int = floor(difference / character_width)
		var ellipsis_text = "..." + text.erase(0, char_count + 3)
		return ellipsis_text
