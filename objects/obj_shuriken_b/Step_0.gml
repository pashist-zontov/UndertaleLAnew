x += cos(alpha)*(mov_speed-adding)
y -= sin(alpha)*(mov_speed-adding)

if adding < 44*additor {
	adding += additor
}
else if adding != 20 {
	additor = 0
	adding = 20
	image_index = choose(0, 1)
	image_speed = 0
}
if adding > 10 and adding < 10.5 {
	adding += 0.5
	alpha = arctan2(y-obj_heart_b.y,obj_heart_b.x-x)
}
