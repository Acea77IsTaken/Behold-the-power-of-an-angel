/// @description Inserte aquí la descripción
// Puede escribir su código en este editor

//spawnear tentaculos
	instance_create_layer(0,180,"att",o_arm_l);
	instance_create_layer(room_width,270,"att",o_arm_R);

//stats

hp = 1000;
hit = 0;

state = "stage1";


//idle animation

idle_ybase = y;        
idle_timer = 0;         
idle_amplitude = 4;     
idle_speed = 0.02;      

idle_current_y = y;  

alarm[0]=60