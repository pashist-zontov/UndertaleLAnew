if array_length(obj_battle_menu.inventory_items) {
	var _i = 0

	while _i < array_length(obj_battle_menu.inventory_items) {
		draw_text(290, 310 + 24*_i, obj_battle_menu.inventory_items[_i].name)
		_i++
	}
}

else {
	draw_text(290, 310, "press a to get free items")
}