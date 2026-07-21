paper_rustle[0] = snd_paper_rustle_1;
paper_rustle[1] = snd_paper_rustle_2;
paper_rustle[2] = snd_paper_rustle_3;

weed_spawn[0] = snd_weed_spawn;

//voice clips//
dialog[0] = snd_dialog_0;
dialog[1] = snd_dialog_1;
dialog[2] = snd_dialog_2;
dialog[3] = snd_dialog_3;
dialog[4] = snd_dialog_4;
dialog[5] = snd_dialog_5;
dialog[6] = snd_dialog_6;
dialog[7] = snd_dialog_7;

fail[0] = snd_fail;
fail[1] = snd_fail_1

win[0] = snd_win;
win[1] = snd_win_1;
win[2] = snd_win_2;


paper_drop[0] = snd_paper_drop;
paper_drop[1] = snd_paper_drop_1;

paper_drop[2] = snd_weed_drop;
paper_drop[3] = snd_weed_drop_1;
paper_drop[4] = snd_weed_drop_2;

music = -1;
voice = -1;

function play_sfx (sfx_name){
		sound_to_play = sfx_name[irandom(array_length(sfx_name)-1)];
		audio_play_sound(sound_to_play,1,0,obj_game_logic.sound_volume,0,random_range(0.7,1.3));
}

function stop_music () {
	if(music != -1){
			audio_stop_sound(music);
			music = -1;
	}
}

function play_voice_random (voice_name){
		sound_to_play = voice_name[irandom(array_length(voice_name)-1)];
		audio_play_sound(sound_to_play,1,0,obj_game_logic.voice_volume,0,1);
}

function play_voice (voice_name,clip_line){
		sound_to_play = voice_name[clip_line];
		voice = audio_play_sound(sound_to_play,1,0,obj_game_logic.voice_volume,0,1);
}

function stop_voice (){
		if(voice != -1){
			audio_stop_sound(voice);
			voice = -1;
	}
}