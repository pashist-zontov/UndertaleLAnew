draw_self()
switch phase {
	case 0:{
		draw_sprite(spr_attack_bar, 0, offtop_x+x, offtop_y+y)
		draw_sprite_ext(spr_attack_line, 0, x+offtop_x/2+bar_line_x, y+offtop_y, 1, 1, 0, c_white, bar_line_x > 328 + offtop_x/2? exp(-diss*(bar_line_x-328 - offtop_x/2)):1)
		break
	}
	case 1:{
		draw_sprite_ext(spr_attack_bar, 0, x+offtop_x+178-178*(bar_width > 0? exp(-diss*bar_width) : 1), y+offtop_y,bar_width > 0? exp(-diss*bar_width) : 1, 1, 0, c_white, bar_width > 0? exp(-diss*bar_width) : 1)
		if bar_line_x <= 328 + 20 + offtop_x/2
			draw_sprite(bar_width/2&4? spr_attack_line : spr_attack_line_i, 0, x+offtop_x/2+bar_line_x, y+offtop_y)
		break
	}
	case 2:{
		draw_sprite_ext(spr_attack_bar, 0, x+offtop_x+178-178*(bar_width > 0? exp(-diss*bar_width) : 1), y+offtop_y,bar_width > 0? exp(-diss*bar_width) : 1, 1, 0, c_white, bar_width > 0? exp(-diss*bar_width) : 1)
		break
	}
}