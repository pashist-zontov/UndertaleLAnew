
draw_set_colour(make_color_rgb(image_alpha*70, image_alpha*185, image_alpha*130))
draw_set_font(fnt_hud)
draw_self()
draw_rectangle(x+2, y+2, x+2+(obj_enemy.hp*123)/(obj_enemy.hp_cap), y+15, false)
draw_set_colour(make_color_rgb(image_alpha*255, image_alpha*255, image_alpha*255))
draw_text(x+30, y, $"{round(obj_enemy.hp)}/{200}")
draw_text(obj_dialogue.actions[1].found ? x+34 : x+14, y-18, obj_dialogue.actions[1].found ? "Alexis" : "Royal Guard")