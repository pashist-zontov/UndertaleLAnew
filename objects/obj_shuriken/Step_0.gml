x += cos(alpha)*(mov_speed-adding)
y -= sin(alpha)*(mov_speed-adding)

if adding < 44*additor {
	adding += additor
}
else if additor {
	additor = 0
	adding = 20
}
if adding > 10 and adding < 10.5 {
	adding += 0.5
	alpha = arctan2(obj_heart_b.y-y,x-obj_heart_b.x)
}