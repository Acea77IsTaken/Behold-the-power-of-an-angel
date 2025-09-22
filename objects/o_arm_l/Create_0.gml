
randomize()

state = "idle"; //idle, charging, attacking, grabbing, returning

idle_ybase = y;        
idle_timer = 0;         
idle_amplitude = 5;     
idle_speed = 0.05;      

idle_current_y = y;  


escape_keys_pressed = 0;
escape_keys_needed = 5;
return_x = 0;
return_y = y;

alarm[0] = irandom_range(room_speed*3,room_speed*30)