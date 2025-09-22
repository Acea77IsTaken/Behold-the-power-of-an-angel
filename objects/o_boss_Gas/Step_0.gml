/// @description Inserte aquí la descripción
// Puede escribir su código en este editor

// Movimiento de rebote como logo DVD
x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);


 bounced = false;

// Rebotar en los lados izquierdo y derecho
if (x <= sprite_width/2) {
    x = sprite_width/2;
    direction = 180 - direction;
    bounced = true;
} else if (x >= room_width - sprite_width/2) {
    x = room_width - sprite_width/2;
    direction = 180 - direction;
    bounced = true;
}

// Rebotar en los lados superior e inferior
if (y <= sprite_height/2) {
    y = sprite_height/2;
    direction = -direction;
    bounced = true;
} else if (y >= room_height - sprite_height/2) {
    y = room_height - sprite_height/2;
    direction = -direction;
    bounced = true;
}

if (direction < 0) direction += 360;
if (direction >= 360) direction -= 360;


if (bounced) {
    speed = 2.5 + random(1);
}



// Spawneo de nubes de gas:
// El intervalo se programa dentro de Alarm_0 al dispararse.