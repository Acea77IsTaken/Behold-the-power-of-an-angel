
//idle animation
idle_timer += idle_speed;
target_y = idle_ybase + sin(idle_timer) * idle_amplitude;
idle_current_y = lerp(idle_current_y, target_y, 0.1);
y = idle_current_y;
	
	


//stages

