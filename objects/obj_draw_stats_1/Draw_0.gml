draw_set_font(fnt_hud)

draw_text(x, y, "LV: " + string(obj_player.LV))
draw_text(x, y+13, "HP: " + string(obj_player.HP) + "/" + string(16+obj_player.LV*4))
draw_text(x, y+26, "G: " + string(obj_player.Gold))

