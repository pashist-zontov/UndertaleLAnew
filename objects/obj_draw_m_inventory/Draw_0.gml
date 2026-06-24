if array_length(obj_player.player_inv) {
	var _i = 0

	while _i < array_length(obj_player.player_inv) {
		draw_text(290, 302 + 24*_i, obj_player.player_inv[_i].name)
		_i++
	}
}

else {
	draw_text(290, 302, "No items.")
}