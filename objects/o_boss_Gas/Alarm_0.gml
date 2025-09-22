/// @description Inserte aquí la descripción
// Puede escribir su código en este editor

angle = irandom(359);
dist = 16; // pequeño offset desde el borde del sprite
sx = x + lengthdir_x(dist, angle);
sy = y + lengthdir_y(dist, angle);

gas = instance_create_layer(sx, sy, "att", o_gas_Cloud);
gas.direction = angle;


hp_ratio = clamp(hp / max_hp, 0, 1);
spawn_interval = round(lerp(20, 90, hp_ratio));
alarm[0] = spawn_interval;