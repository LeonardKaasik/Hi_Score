if(phy_position_y > 340){
	obj_game_logic.points--;
	obj_game_logic.dropped_weed++;
	with obj_sounds{
		//play_voice_random(weed_drop);	
	}
	instance_destroy(self);
}