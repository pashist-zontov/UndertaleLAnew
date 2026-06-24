// Через длину массива инвентаря пробегаемся по нему, чтобы
// поэлементно отрисовать в интерфейсе
var inv_size = array_length(obj_player.player_inv)

offset_x = 220
offset_y = 250

draw_set_font(fnt_dtm_sans)
if inv_size == 0 {
	draw_text(x, y-offset_y, "No items")
}
else {
	for (var i = 0; i < inv_size; i++) {
		draw_text(x, y-offset_y+i*30, obj_player.player_inv[i].name)
	}
}
draw_text(x+offset_x, y-270, string(array_length(obj_player.player_inv))+"/8")

// Объекты визуально отображены криво. Необходимо в дальнейшем придумать,
// как данные элементы интерфейса будут располагаться равномерно и так, чтобы сердце
// не имело неравенства в отступах между ними
draw_text(x, y, "USE")
draw_text(x+90, y, "INFO")
draw_text(x+180, y, "DROP")
