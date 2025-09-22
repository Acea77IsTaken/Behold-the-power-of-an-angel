/// @description Inserte aquí la descripción
// Puede escribir su código en este editor

//stats
hp = 350;
max_hp = hp;

speed = 2.5;
direction = random(360);


hit = 0;

// Spawner de gas: programa primer spawn según vida actual
hp_ratio = clamp(hp / max_hp, 0, 1);
spawn_interval = round(lerp(20, 90, hp_ratio));
alarm[0] = spawn_interval;


image_xscale = 3;
image_yscale = 3;