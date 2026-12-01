class_name Util
extends Node


static func beginning_ellipsis(text: String, element: Node) -> String:
	var font: Font = element.get_theme_font("font")
	var font_size: int = element.get_theme_font_size("font_size")
	var character_width: int = font.get_string_size("W", HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	var text_width: int = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x

	if (element.size.x > text_width):
		return text
	else:
		var difference: int = text_width - element.size.x
		var char_count: int = floor(difference / character_width)
		var ellipsis_text = "..." + text.erase(0, char_count + 3)
		return ellipsis_text
