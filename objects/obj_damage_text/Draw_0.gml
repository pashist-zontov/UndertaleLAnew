var _text = "MISS"

draw_set_font(fnt_attack_s)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)

var _outline = 3

if damage > 0 {
	_text = string(damage)
	draw_set_color(c_red)
	draw_text(x-_outline,y, _text)
	draw_text(x+_outline,y, _text)
	draw_text(x,y-_outline, _text)
	draw_text(x,y+_outline, _text)
	
	draw_text(x-_outline,y-_outline, _text)
	draw_text(x-_outline,y+_outline, _text)
	draw_text(x+_outline,y-_outline, _text)
	draw_text(x+_outline,y+_outline, _text)
	draw_set_color(c_black)
	draw_text(x,y, _text)
}


else {
	draw_set_color(c_gray)
	draw_text(x-_outline,y, _text)
	draw_text(x+_outline,y, _text)
	draw_text(x,y-_outline, _text)
	draw_text(x,y+_outline, _text)
	
	draw_text(x-_outline,y-_outline, _text)
	draw_text(x-_outline,y+_outline, _text)
	draw_text(x+_outline,y-_outline, _text)
	draw_text(x+_outline,y+_outline, _text)
	draw_set_color(c_black)
	draw_text(x,y, _text)
}

draw_set_halign(fa_left)
draw_set_valign(fa_top)