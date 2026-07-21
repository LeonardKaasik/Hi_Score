key_left = sign(keyboard_check(vk_left) + keyboard_check(ord("A"))+touchscreen_button_A);
key_right = sign(keyboard_check(vk_right)+ keyboard_check(ord("D"))+touchscreen_button_D);
key_spin_left = sign(keyboard_check(ord("Q")));
key_spin_right =sign(keyboard_check(ord("E")));
key_up =sign(keyboard_check(vk_up) +  keyboard_check(ord("W")));
key_down =sign(keyboard_check(vk_down) +  keyboard_check(ord("S")));

//phy_position_y = 272;
phy_linear_velocity_y = v_movement;
hand_angle = -phy_position_x*0.2;

if(key_right){
	phy_linear_velocity_x +=hand_speed;
}
if(key_left){
	phy_linear_velocity_x -=hand_speed;
}

if(key_spin_right){
	phy_rotation +=hand_rotat;
}
if(key_spin_left){
	phy_rotation -=hand_rotat;
}

if(key_up){
	v_movement -= hand_speed;
}

if(key_down){
	v_movement += hand_speed;	
}

if(phy_position_x > 320){
	phy_linear_velocity_x = 0;
	phy_position_x = 320;
}

if(phy_position_x < 0){
	phy_linear_velocity_x = 0;	
	phy_position_x = 0;
}

if(phy_position_y > 352){
	v_movement = 0;
	phy_position_y = 351;	
}

if(phy_position_y < 128){
	v_movement = 0;
	phy_position_y = 128;
}

touchscreen_button_D=0;
touchscreen_button_A = 0;