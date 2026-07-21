if(music == -1){
	if(room == rm_splash_screen){
		music = audio_play_sound(snd_music_splash_screen,1,1,obj_game_logic.music_volume,0,1);
	}
	if(room == rm_main_menu){
		music = audio_play_sound(snd_music_menu,1,1,obj_game_logic.music_volume,0,1);
	}
	if(room == rm_intro){
		music = audio_play_sound(snd_music_intro,1,1,obj_game_logic.music_volume,0,1);
	}
	if(room == rm_game){
		music = audio_play_sound(snd_music_game,1,1,obj_game_logic.music_volume,0,1);
	}
	if(room == rm_win){
		music = audio_play_sound(snd_music_win,1,1,obj_game_logic.music_volume,0,1);
	}
	if(room == rm_lose){
		music = audio_play_sound(snd_music_lose,1,0,obj_game_logic.music_volume,0,1);
	}
}