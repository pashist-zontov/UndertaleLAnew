draw_sprite(sprite_index, 0, x, y)
draw_sprite(spr_elems, 0, x, y)
draw_set_colour(8567110);
draw_rectangle(x+80, y+44, x+80+global.hp*51/global.hp_cap, y+57, false)
draw_set_colour(11424978);
draw_rectangle(x+80, y+86, x+80+global.iq*51/global.iq_cap, y+99, false)
draw_set_color(c_white)
draw_set_font(fnt_hud)
var _ostx = 8
draw_set_halign(fa_center);
var _osty = -2
draw_text(x+80+27,y+44+_osty,$"{round(global.hp)? round(global.hp)  : 1}/{global.hp_cap}")
draw_text(x+80+27,y+86+_osty,$"{global.iq*100/global.iq_cap}%")
draw_set_halign(fa_left)
draw_sprite(spr_portrait, image_index*2, x + 15, y + 31)