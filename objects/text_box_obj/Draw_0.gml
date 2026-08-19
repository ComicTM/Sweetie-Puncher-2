draw_self()
if !file_exists("save.ini") {
	draw_set_font(Twilight)
}
if file_exists("save.ini") {
	draw_set_font(Twilight)
}
draw_set_color(c_purple)
draw_text(x+37, y, displayed_text)