if(obj_game_logic.music_volume > 0 and counter < 1){
	obj_game_logic.music_volume -= 0.1;
	audio_sound_gain(obj_sounds.music,obj_game_logic.music_volume,0);
	counter = timeout;
}