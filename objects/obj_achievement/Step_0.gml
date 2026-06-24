if extend = 0 and x_add < 420 {
	x += sqr(abs(x_add-160))
	x_add+=1
}
else if extend = 1 and x_add > 160 {
	x -= sqrt(abs(x_add-160))
	x_add-=10
}
if obj_player.block_movement = 0 {
	instance_destroy()
}