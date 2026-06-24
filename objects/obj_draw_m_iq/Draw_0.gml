draw_set_font(fnt_hud)

var _i = 0

draw_set_color(c_white)

while _i < array_length(obj_dialogue.spells)  {
	if obj_dialogue.spells[_i].iq > global.iq
		draw_set_color(c_gray)
	if obj_dialogue.spells[_i].found {
		draw_text(400, 302, obj_dialogue.spells[obj_heart_b.y_pos].text)
		draw_text(290, 302 + 24*_i*2, obj_dialogue.spells[_i].name)
	}
	else {
		draw_text(400, 302, "???")
		draw_text(290, 302 + 24*_i*2, "???")
	}	

	_i++
}
