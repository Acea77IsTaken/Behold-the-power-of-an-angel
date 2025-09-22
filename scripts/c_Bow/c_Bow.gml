// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información
function c_Bow(){
if(canAttack){
	//esto sinceramente no se que hace, no funciona sin este if, chat me dijo que lo ponga
	if (!variable_instance_exists(id, "bow_charging")) {
		bow_charging = false;
		bow_charge_time = 0;
		max_charge_time = 60; 
	}
	

	if (keyboard_check_pressed(ord("J"))) {
		bow_charging = true;
		bow_charge_time = 0;
	}
	

	if (keyboard_check(ord("J")) && bow_charging) {
		bow_charge_time += 1;
		
		// Limitar el tiempo máximo de carga
		if (bow_charge_time > max_charge_time) {
			bow_charge_time = max_charge_time;
		}

	}
	
	if (keyboard_check_released(ord("J")) && bow_charging) {
		// Crear la flecha con la carga correspondiente
		arrow = instance_create_layer(x, y, "att", o_arrow);
		
		// Calcular multiplicadores basados en la carga
		charge_ratio = bow_charge_time / max_charge_time;
		min_charge_ratio = 0.2; // Mínimo de carga para disparar
		
		if (charge_ratio >= min_charge_ratio) {
			// Velocidad basada en la carga 
			arrow.speed = 8 + (charge_ratio * 12); // Entre 8 y 20
			
			//daño basado en carga
			arrow.dmg = 15 + (charge_ratio * 25); //entre 15 y 40
			
			
		} else {
	//valores de minimo
			arrow.speed = 5;
			arrow.dmg = 10;
			
		}
		
		arrow.direction = 90;
		bow_charging = false;
		bow_charge_time = 0;
		alarm[0] = bowColdown;
	}
	}
}
