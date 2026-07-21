if(room == rm_win){
	if(reset_delay > 0){
		reset_delay--;
	}
	if(reset_delay < 1 and keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
		with obj_sounds{
			stop_music();
		}
		if(points > hiscore){
			hiscore = points;
		}
		reset_delay = 120;
		room_goto(rm_main_menu);
	}
}

if(room == rm_lose){
	if(reset_delay > 0){
		reset_delay--;
	}
	if(reset_delay < 1 and keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
		with obj_sounds{
			stop_music();
		}
		if(points > hiscore){
			hiscore = points;
		}
		reset_delay = 120;
		points = 0;
		dropped_weed = 0;
		room_goto(rm_game);
	}
}

if(room != rm_main_menu){
	if(keyboard_check_pressed(vk_backspace)){
		with obj_sounds{
			stop_music();
		}
		room_goto(rm_main_menu);
	}
}

if(room == rm_main_menu){
	if(points > 0){points = 0;}
	if(dropped_weed > 0){dropped_weed = 0;}
}

if(room == rm_credits){
	if(keyboard_check_pressed(vk_anykey) or mouse_check_button_pressed(mb_any)){
		room_goto(rm_main_menu);	
	}
}

window_set_size(browser_width,browser_height);