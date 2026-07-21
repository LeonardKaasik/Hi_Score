if(start_delay > 0){
	start_delay--;	
	if(keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
		start_delay = 0;	
	}
	opacity = 1-(start_delay/120);
}else{
	with obj_sounds{
		if(voice == -1){
				play_voice(dialog,obj_intro.line);
		}
	}
	if(string_length(text_on_screen) < string_length(dialog[line,0])){
		if(keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
			text_coursor = string_length(dialog[line,0]);	
		}
		text_coursor++;
		text_on_screen = string_copy(dialog[line,0],1,text_coursor);
	}else{
		if(keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
			if(line < 7){
				with obj_sounds{
					stop_voice()
				}
				text_on_screen = "";
				text_coursor = 0;
				line++;
			}else{
				with obj_sounds{
					stop_music();
					stop_voice();
				}
				room_goto(rm_game);	
			}
		}
	}
	
}