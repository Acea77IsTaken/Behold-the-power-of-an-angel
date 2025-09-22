randomize()

state = "idle"; //idle, charging, attacking, grabbing, returning

idle_ybase = y;        
idle_timer = 7;         
idle_amplitude = 8;     
idle_speed = 0.07;      

idle_current_y = y;  

escape_keys_pressed = 0;
escape_keys_needed = 5;
return_x = room_width;
return_y = y;

alarm[0] = irandom_range(room_speed*3,room_speed*30)
