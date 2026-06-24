
draw_set_colour(make_color_rgb(image_alpha*70, image_alpha*185, image_alpha*130))
draw_set_font(fnt_hud)
draw_self()
draw_rectangle(x+118, y+2, x+118+global.hp*51/global.hp_cap, y+15, false)
draw_set_colour(make_color_rgb(image_alpha*255, image_alpha*255, image_alpha*255))
draw_text(x+120,y,$"{round(global.hp)? round(global.hp)  : 1}/{global.hp_cap}")