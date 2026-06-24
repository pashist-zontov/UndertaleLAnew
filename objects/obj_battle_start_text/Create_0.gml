

sentence = obj_dialogue.flavour_text[1].text[0]

audio_play_sound(snd_generic_1_longer,1,1)
audio_play_sound(snd_bounty_hunter_hunter, 1, 1, 0.65)
audio_sound_pitch(snd_bounty_hunter_hunter, 1)

index = 1

alarm[0] = game_get_speed*0.001

draw_set_font(fnt_hud)
draw_set_color(make_color_rgb(255, 255, 255))

obj_player.visible = false
obj_player.block_movement = true

if instance_exists(obj_interact_hitbox){
	instance_destroy(obj_interact_hitbox)
}

if instance_exists(obj_fade_screen) {
	obj_fade_screen.x = 320
	obj_fade_screen.y = 240
	obj_fade_screen.fade = 0
}
