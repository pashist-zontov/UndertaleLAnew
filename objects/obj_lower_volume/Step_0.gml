vol -= 0.01
audio_sound_gain(snd_confined_to_these_walls, vol, 1)
if vol <= 0 {
	audio_stop_all()
	instance_destroy()
}