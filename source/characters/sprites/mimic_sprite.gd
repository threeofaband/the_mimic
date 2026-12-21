@tool
extends CharacterSprite

func play_sound(sound_data: Variant, pitch_scale: float = -1.0, volume: = 1.0, bus: = "Sound", stream: AudioStream = null) -> AudioManagerSingleton.SoundPlayback:
	print(sound_data)
	if sound_data == Sounds.CHARACTER.FLINCH:
		return super.play_sound(Sounds.CHARACTER.FLINCH, 1.5, 2.2)
	elif sound_data == Sounds.CHARACTER.BLOCK:
		return super.play_sound(Sounds.CHARACTER.BLOCK)
	elif sound_data == Sounds.CHARACTER.HURT:
		return super.play_sound(Sounds.JUBILIST.FLINCH, 1.0, 0.5)
	elif sound_data == Sounds.CHARACTER.ATTACK:
		return super.play_sound(Sounds.FISHER.WHIP)
	else:
		return super.play_sound(Sounds.CHILD.FLINCH)
	
