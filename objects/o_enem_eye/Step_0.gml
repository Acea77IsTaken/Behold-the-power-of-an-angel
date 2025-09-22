/// @description Inserte aquí la descripción
// Puede escribir su código en este editor


		if(canShoot)
		{
			canShoot = 0;
			alarm[0] = ReloadSpeed;
			bullet = instance_create_layer(x,y,"Att",o_slime_shot);
			bullet.direction = point_direction(bullet.x,bullet.y,o_uriel.x,o_uriel.y)
		}



