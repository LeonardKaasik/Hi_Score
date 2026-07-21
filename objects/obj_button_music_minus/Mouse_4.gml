image_index = 1;

if(obj_game_logic.music_volume > 0){
	obj_game_logic.music_volume -= 0.1;
	audio_sound_gain(obj_sounds.music,obj_game_logic.music_volume,0);
	counter = timeout;
}