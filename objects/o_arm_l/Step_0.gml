/// @description Inserte aquí la descripción
// Puede escribir su código en este editor
switch(state){
	
	case "idle":
	idle_timer += idle_speed;
	target_y = idle_ybase + sin(idle_timer) * idle_amplitude;
	idle_current_y = lerp(idle_current_y, target_y, 0.1);
	y = idle_current_y;
	break;
	
	case "charging":
	vibra_intensidad = 4; // cuánto se mueve
	x = x + random_range(-vibra_intensidad, vibra_intensidad);
	y = y + random_range(-vibra_intensidad, vibra_intensidad);
	break;
	
	case "attacking":
	speed = 6;
	if(y >= target_height)
	{
		target_height = 0;
		speed = 6;
		direction = point_direction(x,y,o_uriel.x-222,o_uriel.y-106)
	}
	break;
	
	case "grabbing":
	// El brazo mantiene al jugador agarrado
	speed = 0;
	o_uriel.justGrabbed = true;
	// Mover al jugador junto con el brazo
	if (instance_exists(o_uriel)) {
		o_uriel.x = x+222;
		o_uriel.y = y+106;
	}
	
	// Sistema de escape con teclas
	if (keyboard_check_pressed(vk_anykey)) {
		escape_keys_pressed += 1;
		if (escape_keys_pressed >= escape_keys_needed) {
			// Liberar al jugador y volver a posición original
			state = "returning";
			return_x = 0;
			return_y = idle_ybase;
			escape_keys_pressed = 0;
			o_uriel.alarm[2] = 30;
		}
	}
	break;
	
	case "returning":
	// Volver a la posición original
	speed = 3;
	direction = point_direction(x, y, return_x, return_y);
	if (point_distance(x, y, return_x, return_y) < 5) {
		state = "idle";
		x = return_x;
		y = return_y;
		alarm[0] = irandom_range(room_speed*3, room_speed*15);
		speed = 0;
	}
	break;
	
}
