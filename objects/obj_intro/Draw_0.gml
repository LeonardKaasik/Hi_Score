draw_set_alpha(opacity);
draw_sprite(spr_intro_speechbubble,0,x,y);
draw_set_color(c_black);
draw_text_ext(x+32,y+16,text_on_screen,16,176);
if(start_delay < 1){
	if(dialog[line,1] == 0){
		draw_sprite(spr_intro_speechbubble_direction,0,x-58,y+32);
	}else{
		draw_sprite(spr_intro_speechbubble_direction,1,x+200,y+16);
	}
}