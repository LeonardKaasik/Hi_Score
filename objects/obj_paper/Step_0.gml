if(phy_position_y > 340){
	with obj_sounds{
		play_voice_random(paper_drop);	
	}
	instance_destroy(self);
}