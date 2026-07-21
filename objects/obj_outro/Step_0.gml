if (timer > 0){
	timer--;	
}else{
	if(sound_is_played == 0){
	with obj_sounds{
			if(room == rm_lose){
				play_voice_random(fail);
			}
			if(room == rm_win){
				play_voice_random(win);
			}
		}
		sound_is_played = 1;
	}
}