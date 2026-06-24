draw_set_font(fnt_dtm_sans)

draw_text(x, y, "Aurora")
draw_text(x+150, y, "LV: " + string(obj_player.LV))
draw_text(x, y+30, "HP: " + string(obj_player.HP) + "/" + string(16 + obj_player.LV*4))
draw_text(x, y+80, "ATK: " + string(obj_player.ATK))
draw_text(x, y+110, "DEF: " + string(obj_player.DEF))
draw_text(x+150, y+80, "EXP: " + string(obj_player.EXP))
draw_text(x+150, y+110, "NEXT: " + string(obj_player.Next))
draw_text(x, y+160, "WEAPON: " + obj_player.Weapon)
draw_text(x, y+190, "ARMOR: " + obj_player.Armor)
// Вроде говорили, что ачивки больше не нужны. + Не думаю, что это должно показываться
//	draw_text(x, y+240, "Interactables: " + string(obj_items_checked_achievement.total) + "/26")
