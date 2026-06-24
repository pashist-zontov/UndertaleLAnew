if array_length(obj_battle_menu.acts) {
	var _i = 0

	while _i < array_length(obj_battle_menu.acts) {
		draw_text(290, 302 + 24*_i, obj_battle_menu.acts[_i].name)
		_i++
	}
}

else {
	draw_text(290, 302, "how the fuck do you not have acts")
}