switch pos {
	case 0:
		pos = 1
		x += 276
		break
	case 1:
		pos = 0
		x -= 276
		break
}
audio_play_sound(snd_select,1,0)