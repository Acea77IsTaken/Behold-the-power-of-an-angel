// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información
function c_playerMov(){
	

if (keyboard_check(ord("D"))) {
    hspeed = min(hspeed + accel * Sloweness, maxSpeed* Sloweness); 
}
if (keyboard_check(ord("A"))) {
    hspeed = max(hspeed - accel * Sloweness, -maxSpeed* Sloweness); 
}
if (!keyboard_check(ord("A")) && !keyboard_check(ord("D"))) {
    if (abs(hspeed) > 0) {
        if (hspeed > 0) {
            hspeed = max(hspeed - friction, 0);
        } else {
            hspeed = min(hspeed + friction, 0);
        }
    }
}

if (keyboard_check(ord("S"))) {
    vspeed = min(vspeed + accel * Sloweness, maxSpeed* Sloweness); 
}
if (keyboard_check(ord("W"))) {
    vspeed = max(vspeed - accel * Sloweness, -maxSpeed* Sloweness); 
}
if (!keyboard_check(ord("W")) && !keyboard_check(ord("S"))) {
    if (abs(vspeed) > 0) {
        if (vspeed > 0) {
            vspeed = max(vspeed - friction, 0);
        } else {
            vspeed = min(vspeed + friction, 0);
        }
    }
}


x = clamp(x, 0+(sprite_width/2), room_width-(sprite_width/2));
y = clamp(y, 200, room_height-(sprite_height/2));
}

