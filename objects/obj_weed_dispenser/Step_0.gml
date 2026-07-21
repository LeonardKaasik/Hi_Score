//transp = (abs(spawn_timer - spawn_timer_set) / (1 - 0));
if(spawn_timer > 0){
	spawn_timer--;
	old_position = old_position + 0.1*(x-old_position);
}else{
	instance_create_layer(x,y,"Instances",obj_weed);
	with obj_sounds{
			play_sfx(weed_spawn);
	}
	obj_game_logic.points++;
	spawn_timer_set--;
	spawn_timer = spawn_timer_set;
	x = irandom_range(16,448);
}
if(obj_game_logic.dropped_weed > 3){
	with obj_sounds{
		stop_music();
	}
	if(obj_game_logic.points > 4){ 
		room_goto(rm_win);
	}
	else{
		room_goto(rm_lose);
	}
}