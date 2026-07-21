if(room == rm_main_menu){
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	draw_set_font(fnt_text);
	draw_text(176,272,string_concat("SFX volume: ", round(sound_volume*100)));
	draw_text(176,224,string_concat("Voice volume: ", round(voice_volume*100)));
	draw_text(176,176,string_concat("Music volume: ", round(music_volume*100)));
	if(hiscore > 0){
			draw_text(8,8,string_concat("hi score: ", hiscore));
	}
}

if(room == rm_game){
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	draw_text(34,8,string_concat("WEED: ",points));
	draw_set_color(make_color_rgb(255,192,203));
	draw_text(40,24,string_concat("DROPPED WEED: ",dropped_weed));
}
if(room == rm_win){
	draw_set_halign(fa_center);
	draw_set_color(c_white);
	draw_set_font(fnt_big_text);
	draw_text(240,96,string_concat("You chased the high and made the score, duuude!"));
	draw_text(240,160,string_concat("You have made a ",points," WEED smoking utensil"));
	draw_set_font(fnt_text);
	draw_text(240,224,string_concat("press ANY KEY to go to MAIN menu"));
	
}
if(room == rm_lose){
	draw_set_halign(fa_center);
	draw_set_color(c_white);
	draw_set_font(fnt_big_text);
	draw_text(240,192,string_concat("Dude! You dropped too much weed :<"));
	draw_set_font(fnt_text);
	draw_text(240,224,string_concat("Press ANY KEY to try again"));
	draw_text(240,256,string_concat("or backspace to go back to the menu"));
	
}
if(room == rm_credits){
	draw_set_halign(fa_center);
	draw_set_color(c_white);
    draw_text(240,32,string_concat("Thank you for videoplaying our game :3"));
    draw_text(240,64,string_concat("TrashcatOrange: Programming, Pink dude"));
    draw_text(240,96,string_concat("Silver: Sound Effects"));
    draw_text(240,128,string_concat("Leonard Fox: Art, Gray Dude"));
    draw_text(240,160,string_concat("RaptorJesus42: Music"));
	draw_text(240,224,string_concat("press ANY KEY to go to MAIN menu"));
}